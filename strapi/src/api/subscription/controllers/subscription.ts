/**
 * subscription controller
 */

import { factories } from '@strapi/strapi';

export default factories.createCoreController(
    'api::subscription.subscription',
    ({ strapi }) => ({
        async find(ctx) {
            await this.validateQuery(ctx);
            const sanitizedQuery = await this.sanitizeQuery(ctx);

            const subscriptions = await strapi.db
                .query('api::subscription.subscription')
                .findMany({
                    ...sanitizedQuery,
                    where: {
                        ...(sanitizedQuery.where as Record<string, unknown> || {}),
                        user_id: ctx.state.user.id,
                    },
                    orderBy: [
                        { updatedAt: 'desc' },
                        { createdAt: 'desc' },
                    ],
                });

            const sanitizedSubscriptions = await this.sanitizeOutput(
                subscriptions,
                ctx
            );

            return this.transformResponse(sanitizedSubscriptions);
        },
    })
);