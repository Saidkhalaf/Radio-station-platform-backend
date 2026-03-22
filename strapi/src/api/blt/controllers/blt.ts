module.exports = {
    async addTracklistItem(ctx: any) {
        const body = ctx.request.body || {};

        const {
            email,
            sessionId,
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
            !email ||
            !sessionId ||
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

        const TRACK_UID = 'api::track.track';
        const TRACKLIST_UID = 'api::tracklist-item.tracklist-item';

        const moderator = await strapi.db.query('admin::user').findOne({
            where: { email },
            select: ['id', 'username', 'email'],
        });

        if (!moderator) {
            return ctx.badRequest('Moderator not found');
        }

        const setModeratorCreator = async (uid: string, entityId: number) => {
            await strapi.db.query(uid).update({
                where: { id: entityId },
                data: {
                    createdBy: moderator.id,
                    updatedBy: moderator.id,
                } as any,
            });
        };

        const setModeratorUpdater = async (uid: string, entityId: number) => {
            await strapi.db.query(uid).update({
                where: { id: entityId },
                data: {
                    updatedBy: moderator.id,
                } as any,
            });
        };

        let track = await strapi.documents(TRACK_UID).findFirst({
            filters: {
                SessionId: {
                    $eq: sessionId,
                },
            },
            fields: ['id', 'documentId', 'Title', 'SessionId'],
        } as any);

        if (!track) {
            track = await strapi.documents(TRACK_UID).create({
                data: {
                    Title: moderator.email+"_"+Started,
                    SessionId: sessionId,
                },
            } as any);

            if (track?.id != null) {
                await setModeratorCreator(TRACK_UID, Number(track.id));
            }

            track = await strapi.documents(TRACK_UID).findFirst({
                filters: {
                    SessionId: {
                        $eq: sessionId,
                    },
                },
                fields: ['id', 'documentId', 'Title', 'SessionId'],
            } as any);
        }

        if (!track) {
            return ctx.internalServerError('Failed to create or load tracklist');
        }

        const existingItems = await strapi.documents(TRACKLIST_UID).findMany({
            filters: {
                track_id: {
                    documentId: {
                        $eq: track.documentId,
                    },
                },
            },
            fields: ['Order'],
            limit: 1000,
        } as any);

        const maxOrder = existingItems.reduce((max: number, item: any) => {
            return Math.max(max, Number(item.Order) || 0);
        }, 0);

        const nextOrder = maxOrder + 1;

        const tracklistItem = await strapi.documents(TRACKLIST_UID).create({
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
                track_id: track.id,
            } as any,
        } as any);

        if (tracklistItem?.id != null) {
            await setModeratorCreator(TRACKLIST_UID, Number(tracklistItem.id));
        }

        if (track?.id != null) {
            await setModeratorUpdater(TRACK_UID, Number(track.id));
        }

        ctx.body = {
            ok: true,
            order: nextOrder,
            owner: moderator.email,
            moderatorId: moderator.id,
            sessionId,
            tracklistTitle: track.Title,
            trackId: track.id,
            trackDocumentId: track.documentId,
            tracklistItemId: tracklistItem?.id ?? null,
            tracklistItemDocumentId: tracklistItem?.documentId ?? null,
        };
    },
};