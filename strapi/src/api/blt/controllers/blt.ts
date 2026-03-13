module.exports = {
    async addTracklistItem(ctx) {
        const body = ctx.request.body || {};

        const {
            trackDocumentId,
            Title,
            Artist,
            Album,
            Player,
            Source,
            Started,
            Stopped,
            PlayTime,
        } = body;

        if (
            !trackDocumentId ||
            !Title ||
            !Artist ||
            !Album ||
            typeof Player !== 'number' ||
            !Source ||
            !Started ||
            !Stopped ||
            typeof PlayTime !== 'number'
        ) {
            return ctx.badRequest('Missing required fields');
        }

        const parentTrack = await strapi.documents('api::track.track').findOne({
            documentId: trackDocumentId,
            populate: ['createdBy'],
        });

        if (!parentTrack) {
            return ctx.badRequest('Track not found');
        }

        const createdById = parentTrack.createdBy?.id;

        if (!createdById) {
            return ctx.badRequest('Parent track has no createdBy user');
        }

        const existingItems = await strapi.documents('api::tracklist-item.tracklist-item').findMany({
            filters: {
                track_id: {
                    documentId: {
                        $eq: trackDocumentId,
                    },
                },
            },
            limit: 1000,
        });

        const nextOrder = existingItems.length + 1;

        const tracklistItem = await strapi.documents('api::tracklist-item.tracklist-item').create({
            data: {
                Order: nextOrder,
                Title,
                Artist,
                Album,
                Player,
                Source,
                Started,
                Stopped,
                PlayTime,
                track_id: trackDocumentId,
                createdBy: createdById,
            },
        });

        ctx.body = {
            ok: true,
            order: nextOrder,
            owner: createdById,
            tracklistItemDocumentId: tracklistItem.documentId,
        };
    },
};