// ./src/api/track/services/csv-import.ts

import path from 'path'
import fs from 'fs/promises'
import { parse } from 'csv-parse/sync'
import crypto from 'crypto'

type ImportArgs = {
    trackId: number
    uploadFileId: number
}

type CsvRow = Record<string, unknown>

type NormalizedRow = {
    Order: number
    Title: string
    Artist: string
    Album: string
    Player: number
    Source: string
    Started: string | null
    Stopped: string | null
    PlayTime: number
}

type ExistingTracklistItem = {
    id: number
    Order?: number
    Title?: string
    Artist?: string
    Album?: string
    Player?: number
    Source?: string
    Started?: string | Date | null
    Stopped?: string | Date | null
    PlayTime?: number
}

const TRACK_UID = 'api::track.track'
const TRACKLIST_UID = 'api::tracklist-item.tracklist-item'
const UPLOAD_UID = 'plugin::upload.file'

function stripLeadingSlash(value: string) {
    return value.startsWith('/') ? value.slice(1) : value
}

async function readCsvText(uploadUrl: string) {
    const relativePath = stripLeadingSlash(uploadUrl)
    const absolutePath = path.join(strapi.dirs.static.public, relativePath)
    return fs.readFile(absolutePath, 'utf8')
}

function parseCsvText(text: string): CsvRow[] {
    for (const delimiter of [',', ';', '\t']) {
        try {
            const rows = parse(text, {
                columns: true,
                skip_empty_lines: true,
                bom: true,
                trim: true,
                delimiter,
            }) as CsvRow[]

            if (rows.length > 0) return rows
        } catch {
            // try next delimiter
        }
    }

    return []
}

function parsePlayTime(value: unknown): number {
    if (value == null) return 0

    const raw = String(value).trim()
    if (!raw) return 0
    if (/^\d+$/.test(raw)) return Number(raw)

    const parts = raw.split(':').map(Number)
    if (parts.some(Number.isNaN)) return 0

    if (parts.length === 2) {
        const [mm, ss] = parts
        return mm * 60 + ss
    }

    if (parts.length === 3) {
        const [hh, mm, ss] = parts
        return hh * 3600 + mm * 60 + ss
    }

    return 0
}

function parseDjDate(value: unknown): string | null {
    if (value == null) return null

    const raw = String(value).trim()
    if (!raw) return null

    const native = new Date(raw)
    if (!Number.isNaN(native.getTime())) {
        return native.toISOString()
    }

    const match = raw.match(
        /^(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun)\s+([A-Za-z]{3})\s+(\d{1,2})\s+(\d{2}):(\d{2}):(\d{2})\s+([A-Za-z]+)\s+(\d{4})$/
    )

    if (!match) return null

    const [, month, day, hh, mm, ss, tz, year] = match

    const monthIndexMap: Record<string, number> = {
        Jan: 0,
        Feb: 1,
        Mar: 2,
        Apr: 3,
        May: 4,
        Jun: 5,
        Jul: 6,
        Aug: 7,
        Sep: 8,
        Oct: 9,
        Nov: 10,
        Dec: 11,
    }

    const timezoneOffsetMap: Record<string, number> = {
        UTC: 0,
        GMT: 0,
        CET: 60,
        CEST: 120,
    }

    const monthIndex = monthIndexMap[month]
    if (monthIndex === undefined) return null

    const offsetMinutes = timezoneOffsetMap[tz] ?? 0

    const utcMs =
        Date.UTC(
            Number(year),
            monthIndex,
            Number(day),
            Number(hh),
            Number(mm),
            Number(ss)
        ) -
        offsetMinutes * 60 * 1000

    const date = new Date(utcMs)
    return Number.isNaN(date.getTime()) ? null : date.toISOString()
}

function normalizeRow(row: CsvRow, order: number): NormalizedRow {
    return {
        Order: order,
        Title: String(row['Title'] ?? row['title'] ?? '').trim(),
        Artist: String(row['Artist'] ?? row['artist'] ?? '').trim(),
        Album: String(row['Album'] ?? row['album'] ?? '').trim(),
        Player: Number(row['Player'] ?? row['player'] ?? 0) || 0,
        Source: String(row['Source'] ?? row['source'] ?? '').trim(),
        Started: parseDjDate(row['Started'] ?? row['started'] ?? null),
        Stopped: parseDjDate(row['Stopped'] ?? row['stopped'] ?? null),
        PlayTime: parsePlayTime(
            row['Play Time'] ??
            row['PlayTime'] ??
            row['play_time'] ??
            row['playTime'] ??
            null
        ),
    }
}

function isValidRow(row: NormalizedRow) {
    return Boolean(
        row.Title &&
        row.Artist &&
        row.Album &&
        row.Source &&
        row.Started &&
        row.Stopped
    )
}

function toIsoOrNull(value: string | Date | null | undefined) {
    if (!value) return null

    const date = value instanceof Date ? value : new Date(value)
    return Number.isNaN(date.getTime()) ? null : date.toISOString()
}

function fingerprintBase(row: {
    Title: string
    Artist: string
    Album: string
    Player: number
    Source: string
    Started: string | null
    Stopped: string | null
    PlayTime: number
}) {
    return crypto.createHash('sha1').update(JSON.stringify(row)).digest('hex')
}

function fingerprintRow(row: NormalizedRow) {
    return fingerprintBase({
        Title: row.Title,
        Artist: row.Artist,
        Album: row.Album,
        Player: row.Player,
        Source: row.Source,
        Started: row.Started,
        Stopped: row.Stopped,
        PlayTime: row.PlayTime,
    })
}

function fingerprintExisting(item: ExistingTracklistItem) {
    return fingerprintBase({
        Title: String(item.Title ?? '').trim(),
        Artist: String(item.Artist ?? '').trim(),
        Album: String(item.Album ?? '').trim(),
        Player: Number(item.Player ?? 0) || 0,
        Source: String(item.Source ?? '').trim(),
        Started: toIsoOrNull(item.Started),
        Stopped: toIsoOrNull(item.Stopped),
        PlayTime: Number(item.PlayTime ?? 0) || 0,
    })
}

async function getTrackCreatorId(trackId: number) {
    const track = await strapi.db.query(TRACK_UID).findOne({
        where: { id: trackId },
        populate: {
            createdBy: {
                select: ['id'],
            },
        },
    } as any)

    return track?.createdBy?.id ? Number(track.createdBy.id) : null
}

async function getExistingTracklistItems(trackId: number): Promise<ExistingTracklistItem[]> {
    const items = await strapi.db.query(TRACKLIST_UID).findMany({
        where: {
            track_id: {
                id: trackId,
            },
        },
        select: [
            'id',
            'Order',
            'Title',
            'Artist',
            'Album',
            'Player',
            'Source',
            'Started',
            'Stopped',
            'PlayTime',
        ],
    } as any)

    return (items ?? []) as ExistingTracklistItem[]
}

async function setAdminCreator(itemId: number, adminUserId: number | null) {
    if (!adminUserId) return

    await strapi.db.query(TRACKLIST_UID).update({
        where: { id: itemId },
        data: {
            createdBy: adminUserId,
            updatedBy: adminUserId,
        } as any,
    })
}

async function createTracklistItem(trackId: number, row: NormalizedRow, creatorId: number | null) {
    const created = await strapi.documents(TRACKLIST_UID).create({
        data: {
            ...row,
            track_id: trackId,
        } as any,
    } as any)

    if (created?.id != null) {
        await setAdminCreator(Number(created.id), creatorId)
    }

    return created
}

async function updateTracklistItemOrder(itemId: number, order: number, creatorId: number | null) {
    await strapi.db.query(TRACKLIST_UID).update({
        where: { id: itemId },
        data: {
            Order: order,
            ...(creatorId
                ? {
                    updatedBy: creatorId,
                }
                : {}),
        } as any,
    })
}

const csvImportService = {
    async importTracklistFromCsvMedia({ trackId, uploadFileId }: ImportArgs) {
        const uploadFile = await strapi.documents(UPLOAD_UID).findOne({
            documentId: String(uploadFileId),
        } as any).catch(() => null)

        const fallbackUploadFile =
            uploadFile ??
            (await strapi.db.query(UPLOAD_UID).findOne({
                where: { id: uploadFileId },
                select: ['id', 'url'],
            } as any))

        if (!fallbackUploadFile?.url) {
            return { createdCount: 0, skippedCount: 0, updatedCount: 0 }
        }

        const creatorId = await getTrackCreatorId(trackId)
        const csvText = await readCsvText(String(fallbackUploadFile.url))
        const rawRows = parseCsvText(csvText)

        if (rawRows.length === 0) {
            return { createdCount: 0, skippedCount: 0, updatedCount: 0 }
        }

        const existingItems = await getExistingTracklistItems(trackId)
        const existingByFingerprint = new Map<string, ExistingTracklistItem>()

        for (const item of existingItems) {
            existingByFingerprint.set(fingerprintExisting(item), item)
        }

        let createdCount = 0
        let skippedCount = 0
        let updatedCount = 0

        for (let index = 0; index < rawRows.length; index++) {
            const normalized = normalizeRow(rawRows[index], index + 1)

            if (!isValidRow(normalized)) {
                skippedCount++
                continue
            }

            const fingerprint = fingerprintRow(normalized)
            const existing = existingByFingerprint.get(fingerprint)

            if (existing) {
                if (Number(existing.Order ?? 0) !== normalized.Order) {
                    await updateTracklistItemOrder(existing.id, normalized.Order, creatorId)
                    updatedCount++
                }
                continue
            }

            const created = await createTracklistItem(trackId, normalized, creatorId)

            if (created?.id != null) {
                existingByFingerprint.set(fingerprint, {
                    id: Number(created.id),
                    ...normalized,
                })
            }

            createdCount++
        }

        return { createdCount, skippedCount, updatedCount }
    },
}

export default () => csvImportService