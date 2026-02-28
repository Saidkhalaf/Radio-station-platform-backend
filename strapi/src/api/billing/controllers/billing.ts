// strapi/src/api/billing/controllers/subscription_checkout.ts
export default {
    async createSubscriptionCheckoutSession(ctx) {
        // Manual JWT authentication
        const authHeader = ctx.request.header.authorization;
        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return ctx.unauthorized('No authorization token provided');
        }

        const token = authHeader.replace('Bearer ', '');

        try {
            // Verify JWT token
            const decoded = await strapi.plugins['users-permissions'].services.jwt.verify(token);

            // Fetch user
            const user = await strapi.query('plugin::users-permissions.user').findOne({
                where: {id: decoded.id},
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            // Create Stripe checkout session
            const {sessionId, url} = await strapi
                .service('api::billing.billing')
                .createSubscriptionCheckoutSession({
                    userId: user.id,
                    userEmail: user.email,
                    origin: ctx.request.header.origin || process.env.FRONTEND_ORIGIN,
                });

            ctx.body = {sessionId, url};
        } catch (error) {
            return ctx.unauthorized('Invalid or expired token');
        }
    },
    async createDonationCheckoutSession(ctx) {
        //TODO : IMPLEMENT THE CHECKOUT SESSION FOR DONATION (CONTROLLER)


    },


};