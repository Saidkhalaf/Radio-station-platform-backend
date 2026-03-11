/**
 * donation controller
 */

import { factories } from '@strapi/strapi';

export default factories.createCoreController(
    'api::donation.donation',
    ({ strapi }) => ({
        async find(ctx) {
            await this.validateQuery(ctx);
            const sanitizedQuery = await this.sanitizeQuery(ctx);

            const where = {
                ...(sanitizedQuery.where as Record<string, unknown> || {}),
                userId: ctx.state.user.id,
            };

            const donations = await strapi.db.query('api::donation.donation').findMany({
                ...sanitizedQuery,
                where,
                orderBy: [
                    { processed_at: 'desc' },
                    { createdAt: 'desc' },
                ],
            });

            const sanitizedDonations = await this.sanitizeOutput(donations, ctx);

            return this.transformResponse(sanitizedDonations);
        },
    })
);