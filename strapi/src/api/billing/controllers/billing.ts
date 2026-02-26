// strapi/src/api/billing/controllers/billing.ts
import { factories } from '@strapi/strapi';

export default factories.createCoreController('api::billing.billing', ({ strapi }) => ({
    async createSupporterCheckoutSession(ctx) {
        const user = ctx.state.user; // Strapi authenticated user (Users & Permissions)

        if (!user) return ctx.unauthorized('Unauthorized');

        const { sessionId, url } = await strapi
            .service('api::billing.billing')
            .createSupporterCheckoutSession({
                userId: user.id,
                userEmail: user.email,
                origin: ctx.request.header.origin || process.env.FRONTEND_ORIGIN,
            });

        ctx.body = { sessionId, url };
    },
}));