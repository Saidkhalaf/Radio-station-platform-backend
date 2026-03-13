module.exports = {
    async addTracklistItem(ctx: any) {
        const body = ctx.request.body || {};

        const {
            email,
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

        const moderator = await strapi.db.query('admin::user').findOne({
            where: { email },
            select: ['id', 'username', 'email'],
        });

        if (!moderator) {
            return ctx.badRequest('Moderator not found');
        }

        const existingItems = await strapi.documents('api::tracklist-item.tracklist-item').findMany({
            fields: ['Order'],
            limit: 1000,
        });

        const maxOrder = existingItems.reduce((max: number, item: any) => {
            return Math.max(max, Number(item.Order) || 0);
        }, 0);

        const nextOrder = maxOrder + 1;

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
                createdBy: moderator.id,
            },
        });

        ctx.body = {
            ok: true,
            order: nextOrder,
            owner:  moderator.email,
            tracklistItemDocumentId: tracklistItem.documentId,
        };
    },
};