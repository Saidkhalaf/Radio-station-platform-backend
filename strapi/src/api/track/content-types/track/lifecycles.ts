// ./src/api/track/content-types/track/lifecycles.ts

const IMPORT_FIELD = 'tracklist_items_import'

type CsvImportState = {
    shouldImport: boolean
    incomingFileId: number | null
}

function mediaId(value: any): number | null {
    if (!value) return null
    if (typeof value === 'number') return value
    if (Array.isArray(value)) return mediaId(value[0])

    if (typeof value === 'object') {
        if (value.id) return Number(value.id)
        if (Array.isArray(value.set)) return mediaId(value.set[0])
        if (Array.isArray(value.connect)) return mediaId(value.connect[0])
    }

    return null
}

async function existingImportFileId(where: any) {
    if (where?.documentId) {
        const track = await strapi.documents('api::track.track').findOne({
            documentId: String(where.documentId),
            populate: [IMPORT_FIELD],
        } as any)

        return Number(track?.[IMPORT_FIELD]?.id ?? track?.[IMPORT_FIELD]?.[0]?.id ?? 0) || null
    }

    if (where?.id) {
        const track = await strapi.db.query('api::track.track').findOne({
            where: { id: Number(where.id) },
            populate: [IMPORT_FIELD],
        } as any)

        return Number(track?.[IMPORT_FIELD]?.id ?? track?.[IMPORT_FIELD]?.[0]?.id ?? 0) || null
    }

    return null
}

async function runImport(event: any) {
    const state = event?.state?.csvImport as CsvImportState | undefined
    const trackId = Number(event?.result?.id ?? 0)

    if (!state?.shouldImport || !state.incomingFileId || !trackId) return

    await strapi.service('api::track.csv-import').importTracklistFromCsvMedia({
        trackId,
        uploadFileId: state.incomingFileId,
    })
}

export default {
    async beforeCreate(event: any) {
        event.state ??= {}
        event.state.csvImport = {
            shouldImport: Boolean(mediaId(event?.params?.data?.[IMPORT_FIELD])),
            incomingFileId: mediaId(event?.params?.data?.[IMPORT_FIELD]),
        } satisfies CsvImportState
    },

    async afterCreate(event: any) {
        await runImport(event)
    },

    async beforeUpdate(event: any) {
        const data = event?.params?.data ?? {}
        const incomingFileId = Object.prototype.hasOwnProperty.call(data, IMPORT_FIELD)
            ? mediaId(data[IMPORT_FIELD])
            : null

        event.state ??= {}
        event.state.csvImport = {
            shouldImport: false,
            incomingFileId: null,
        } satisfies CsvImportState

        if (!Object.prototype.hasOwnProperty.call(data, IMPORT_FIELD) || !incomingFileId) return

        const currentFileId = await existingImportFileId(event?.params?.where)

        event.state.csvImport = {
            shouldImport: Number(incomingFileId) !== Number(currentFileId),
            incomingFileId,
        } satisfies CsvImportState
    },

    async afterUpdate(event: any) {
        await runImport(event)
    },
}