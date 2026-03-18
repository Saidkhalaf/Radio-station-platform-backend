// strapi/src/api/billing/controllers/billing.ts
export default {
    async createSubscriptionCheckoutSession(ctx) {
        strapi.log.info(`AUTH HEADER: ${ctx.request.header.authorization}`);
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
                where: { id: decoded.id },
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            // Create Stripe checkout session
            const { sessionId, url } = await strapi
                .service('api::billing.billing')
                .createSupporterCheckoutSession({
                    userId: user.id,
                    userEmail: user.email,
                    origin: ctx.request.header.origin || process.env.FRONTEND_ORIGIN,
                });

            ctx.body = { sessionId, url };
        } catch (error) {
            const message = (error as any)?.message || 'Unexpected error';
            strapi.log.error(`ERROR MSG: ${message}`);

            if (message.toLowerCase().includes('token')) {
                return ctx.unauthorized('Invalid or expired token');
            }

            return ctx.badRequest(message);
        }
    },

    async createDonationCheckoutSession(ctx) {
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
                where: { id: decoded.id },
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            // Validate amount from request body (in Euros)
            const { amount } = ctx.request.body;
            if (!amount || typeof amount !== 'number' || amount <= 0) {
                return ctx.badRequest('Valid donation amount in Euros is required (e.g., 10.00 for €10)');
            }

            // Create Stripe checkout session for one-time donation
            const { sessionId, url } = await strapi
                .service('api::billing.billing')
                .createDonationCheckoutSession({
                    userId: user.id,
                    userEmail: user.email,
                    userName: user.username,
                    amount,
                    origin: ctx.request.header.origin || process.env.FRONTEND_ORIGIN,
                });

            ctx.body = { sessionId, url };
        } catch (error) {
            strapi.log.error('Error creating donation checkout session:', error);
            return ctx.badRequest('Failed to create donation checkout session');
        }
    },

    async cancelSubscription(ctx) {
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
                where: { id: decoded.id },
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            // Cancel subscription
            const result = await strapi
                .service('api::billing.billing')
                .cancelUserSubscription({
                    userId: user.id,
                });

            if (!result.success) {
                return ctx.badRequest(result.message || 'Failed to cancel subscription');
            }

            ctx.body = { 
                success: true, 
                message: 'Subscription cancelled successfully',
                cancelAtPeriodEnd: result.cancelAtPeriodEnd,
            };
        } catch (error) {
            strapi.log.error('Error cancelling subscription:', error);
            return ctx.badRequest('Failed to cancel subscription');
        }
    },

    async getCustomerPortalSession(ctx) {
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
                where: { id: decoded.id },
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            // Create Stripe customer portal session
            const result = await strapi
                .service('api::billing.billing')
                .createCustomerPortalSession({
                    userId: user.id,
                    origin: ctx.request.header.origin || process.env.FRONTEND_ORIGIN,
                });

            if (!result.success) {
                return ctx.badRequest(result.message || 'Failed to create customer portal session');
            }

            ctx.body = { 
                success: true, 
                url: result.url,
            };
        } catch (error) {
            strapi.log.error('Error creating customer portal session:', error);
            return ctx.badRequest('Failed to create customer portal session');
        }
    },
};