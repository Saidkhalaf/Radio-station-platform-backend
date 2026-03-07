// ./src/api/track/content-types/track/lifecycles.ts

const IMPORT_FIELD = 'tracklist_items_import'

type CsvImportState = {
    shouldImport: boolean
    incomingFileId: number | null
}

function extractSingleMediaId(value: any): number | null {
    if (!value) return null

    if (typeof value === 'number') return value

    if (Array.isArray(value)) {
        const first = value[0]
        if (typeof first === 'number') return first
        if (first?.id) return Number(first.id)
    }

    if (typeof value === 'object') {
        if (value.id) return Number(value.id)

        if (Array.isArray(value.connect) && value.connect[0]?.id) {
            return Number(value.connect[0].id)
        }
    }

    return null
}

function hasOwn(obj: any, key: string) {
    return Boolean(obj && Object.prototype.hasOwnProperty.call(obj, key))
}

async function runImportIfNeeded(event: any) {
    const { result, state } = event
    const csvImport = state?.csvImport as CsvImportState | undefined

    if (!csvImport?.shouldImport || !csvImport.incomingFileId) return
    if (!result?.id) return

    await strapi.service('api::track.csv-import').importTracklistFromCsvMedia({
        trackId: Number(result.id),
        uploadFileId: csvImport.incomingFileId,
    })
}

export default {
    async beforeCreate(event: any) {
        const incomingFileId = extractSingleMediaId(event?.params?.data?.[IMPORT_FIELD])

        event.state = event.state || {}
        event.state.csvImport = {
            shouldImport: Boolean(incomingFileId),
            incomingFileId,
        } satisfies CsvImportState
    },

    async afterCreate(event: any) {
        await runImportIfNeeded(event)
    },

    async beforeUpdate(event: any) {
        const params = event?.params
        const where = params?.where
        const data = params?.data || {}

        const trackId = where?.id
        const trackDocumentId = where?.documentId

        event.state = event.state || {}
        event.state.csvImport = {
            shouldImport: false,
            incomingFileId: null,
        } satisfies CsvImportState

        if (!trackId || !trackDocumentId) return
        if (!hasOwn(data, IMPORT_FIELD)) return

        const existingTrack = await strapi.documents('api::track.track').findOne({
            documentId: String(trackDocumentId),
            populate: [IMPORT_FIELD],
        } as any)

        const existingFileId =
            existingTrack?.[IMPORT_FIELD]?.id ??
            (Array.isArray(existingTrack?.[IMPORT_FIELD]) ? existingTrack[IMPORT_FIELD][0]?.id : null) ??
            null

        const incomingFileId = extractSingleMediaId(data[IMPORT_FIELD])

        event.state.csvImport = {
            shouldImport: Boolean(incomingFileId) && Number(incomingFileId) !== Number(existingFileId),
            incomingFileId,
        } satisfies CsvImportState
    },

    async afterUpdate(event: any) {
        await runImportIfNeeded(event)
    },
}