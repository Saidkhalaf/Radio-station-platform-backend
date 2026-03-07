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

const MONTHS: Record<string, number> = {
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

const TIMEZONES: Record<string, number> = {
    UTC: 0,
    GMT: 0,
    CET: 60,
    CEST: 120,
}

function text(value: unknown, fallback = '') {
    const v = String(value ?? '').trim()
    return v || fallback
}

function numberValue(value: unknown, fallback = 0) {
    const n = Number(value)
    return Number.isFinite(n) ? n : fallback
}

function stripLeadingSlash(value: string) {
    return value.startsWith('/') ? value.slice(1) : value
}

async function readCsvText(uploadUrl: string) {
    const absolutePath = path.join(strapi.dirs.static.public, stripLeadingSlash(uploadUrl))
    return fs.readFile(absolutePath, 'utf8')
}

function hasExpectedHeaders(rows: CsvRow[]) {
    const keys = Object.keys(rows[0] ?? {}).map((k) => k.trim().toLowerCase())
    return ['title', 'artist', 'album', 'player', 'source', 'started', 'stopped', 'play time', 'playtime', 'play_time']
        .some((k) => keys.includes(k))
}

function parseCsvText(textValue: string): CsvRow[] {
    for (const delimiter of [',', ';', '\t']) {
        try {
            const rows = parse(textValue, {
                columns: true,
                skip_empty_lines: true,
                bom: true,
                trim: true,
                delimiter,
            }) as CsvRow[]

            if (rows.length && hasExpectedHeaders(rows)) return rows
        } catch {}
    }

    return []
}

function parsePlayTime(value: unknown): number {
    const raw = text(value)
    if (!raw) return 0
    if (/^\d+$/.test(raw)) return Number(raw)

    const parts = raw.split(':').map(Number)
    if (parts.some(Number.isNaN)) return 0

    if (parts.length === 2) return parts[0] * 60 + parts[1]
    if (parts.length === 3) return parts[0] * 3600 + parts[1] * 60 + parts[2]

    return 0
}

function parseDjDate(value: unknown): string | null {
    const raw = text(value)
    if (!raw) return null

    const native = new Date(raw)
    if (!Number.isNaN(native.getTime())) return native.toISOString()

    const match = raw.match(
        /^(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun)\s+([A-Za-z]{3})\s+(\d{1,2})\s+(\d{2}):(\d{2}):(\d{2})\s+([A-Za-z]+)\s+(\d{4})$/
    )

    if (!match) return null

    const [, month, day, hh, mm, ss, tz, year] = match
    const monthIndex = MONTHS[month]
    if (monthIndex == null) return null

    const utcMs =
        Date.UTC(
            Number(year),
            monthIndex,
            Number(day),
            Number(hh),
            Number(mm),
            Number(ss)
        ) - (TIMEZONES[tz] ?? 0) * 60 * 1000

    const date = new Date(utcMs)
    return Number.isNaN(date.getTime()) ? null : date.toISOString()
}

function normalizeRow(row: CsvRow, order: number): NormalizedRow {
    return {
        Order: order,
        Title: text(row['Title'] ?? row['title'], 'No Title'),
        Artist: text(row['Artist'] ?? row['artist'], 'No Artist'),
        Album: text(row['Album'] ?? row['album'], 'No Album'),
        Player: numberValue(row['Player'] ?? row['player'], 0),
        Source: text(row['Source'] ?? row['source'], 'Unknown Source'),
        Started: parseDjDate(row['Started'] ?? row['started']),
        Stopped: parseDjDate(row['Stopped'] ?? row['stopped']),
        PlayTime: parsePlayTime(
            row['Play Time'] ??
            row['PlayTime'] ??
            row['play_time'] ??
            row['playTime']
        ),
    }
}

function defaultsUsed(row: CsvRow) {
    return [
        !text(row['Title'] ?? row['title']) && 'Title',
        !text(row['Artist'] ?? row['artist']) && 'Artist',
        !text(row['Album'] ?? row['album']) && 'Album',
        !text(row['Source'] ?? row['source']) && 'Source',
    ].filter(Boolean) as string[]
}

function validateRow(row: NormalizedRow) {
    const errors = [
        !row.Started && 'invalid Started',
        !row.Stopped && 'invalid Stopped',
    ].filter(Boolean) as string[]

    return { valid: errors.length === 0, errors }
}

function toIsoOrNull(value: string | Date | null | undefined) {
    if (!value) return null
    const date = value instanceof Date ? value : new Date(value)
    return Number.isNaN(date.getTime()) ? null : date.toISOString()
}

function fingerprint(data: Omit<NormalizedRow, 'Order'>) {
    return crypto.createHash('sha1').update(JSON.stringify(data)).digest('hex')
}

function fingerprintRow(row: NormalizedRow) {
    return fingerprint({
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
    return fingerprint({
        Title: text(item.Title, 'No Title'),
        Artist: text(item.Artist, 'No Artist'),
        Album: text(item.Album, 'No Album'),
        Player: numberValue(item.Player, 0),
        Source: text(item.Source, 'Unknown Source'),
        Started: toIsoOrNull(item.Started),
        Stopped: toIsoOrNull(item.Stopped),
        PlayTime: numberValue(item.PlayTime, 0),
    })
}

async function getTrackCreatorId(trackId: number) {
    const track = await strapi.db.query(TRACK_UID).findOne({
        where: { id: trackId },
        populate: { createdBy: { select: ['id'] } },
    } as any)

    return Number(track?.createdBy?.id ?? 0) || null
}

async function getExistingTracklistItems(trackId: number): Promise<ExistingTracklistItem[]> {
    const items = await strapi.db.query(TRACKLIST_UID).findMany({
        where: { track_id: { id: trackId } },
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
            ...(creatorId ? { updatedBy: creatorId } : {}),
        } as any,
    })
}

const emptyResult = () => ({
    createdCount: 0,
    skippedCount: 0,
    updatedCount: 0,
    duplicateCount: 0,
    invalidRows: [] as Array<{ rowNumber: number; errors: string[]; row: NormalizedRow }>,
})

const csvImportService = {
    async importTracklistFromCsvMedia({ trackId, uploadFileId }: ImportArgs) {
        const uploadFile = await strapi.db.query(UPLOAD_UID).findOne({
            where: { id: uploadFileId },
            select: ['id', 'url'],
        } as any)

        if (!uploadFile?.url) return emptyResult()

        const [creatorId, rawRows, existingItems] = await Promise.all([
            getTrackCreatorId(trackId),
            readCsvText(String(uploadFile.url)).then(parseCsvText),
            getExistingTracklistItems(trackId),
        ])

        if (!rawRows.length) return emptyResult()

        const existingByFingerprint = new Map(
            existingItems.map((item) => [fingerprintExisting(item), item])
        )

        const result = emptyResult()

        for (const [index, rawRow] of rawRows.entries()) {
            const normalized = normalizeRow(rawRow, index + 1)
            const validation = validateRow(normalized)

            if (!validation.valid) {
                result.skippedCount++
                result.invalidRows.push({
                    rowNumber: index + 2,
                    errors: validation.errors,
                    row: normalized,
                })
                strapi.log.warn(`[csv-import] Skipping row ${index + 2}: ${validation.errors.join(', ')}`)
                continue
            }

            const usedDefaults = defaultsUsed(rawRow)
            if (usedDefaults.length) {
                strapi.log.info(`[csv-import] Row ${index + 2} used defaults for: ${usedDefaults.join(', ')}`)
            }

            const rowFingerprint = fingerprintRow(normalized)
            const existing = existingByFingerprint.get(rowFingerprint)

            if (existing) {
                if (Number(existing.Order ?? 0) !== normalized.Order) {
                    await updateTracklistItemOrder(existing.id, normalized.Order, creatorId)
                    result.updatedCount++
                } else {
                    result.duplicateCount++
                }
                continue
            }

            const created = await createTracklistItem(trackId, normalized, creatorId)
            if (created?.id != null) {
                existingByFingerprint.set(rowFingerprint, {
                    id: Number(created.id),
                    ...normalized,
                })
                result.createdCount++
            }
        }

        return result
    },
}

export default () => csvImportService