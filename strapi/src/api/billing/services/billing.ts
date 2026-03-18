import type Stripe from 'stripe';

type SupporterStatus = 'ACTIVE' | 'PAST_DUE' | 'CANCELED';

type CreateSessionArgs = {
    userId: string | number;
    userEmail?: string | null;
    origin?: string | null;
};

type CreateDonationSessionArgs = {
    userId: string | number;
    userEmail?: string | null;
    userName?: string | null;
    amount: number;
    origin?: string | null;
};

function getStripe(): Stripe {
    const StripeLib = require('stripe');
    const key = process.env.STRIPE_SECRET_KEY;
    if (!key) throw new Error('Missing STRIPE_SECRET_KEY');

    return new StripeLib(key, {
        apiVersion: '2026-02-25.clover',
    });
}

function toIsoFromUnixSeconds(sec?: number | null): string | null {
    if (!sec) return null;
    return new Date(sec * 1000).toISOString();
}

function extractCustomerId(sub: Stripe.Subscription): string | null {
    if (!sub.customer) return null;
    if (typeof sub.customer === 'string') return sub.customer;
    return sub.customer.id ?? null;
}

function computePrice(sub: Stripe.Subscription): number {
    const firstItem = sub.items?.data?.[0];
    const unitAmount = firstItem?.price?.unit_amount ?? 0; // cents
    return unitAmount / 100;
}

function getPeriodFromSubscription(sub: Stripe.Subscription): {
    periodStartSec: number | null;
    periodEndSec: number | null;
} {
    const firstItem = sub.items?.data?.[0];
    return {
        periodStartSec: firstItem?.current_period_start ?? null,
        periodEndSec: firstItem?.current_period_end ?? null,
    };
}

async function findStrapiRoleIdByName(roleName: string): Promise<number | null> {
    const role = await strapi.db.query('plugin::users-permissions.role').findOne({
        where: {name: roleName},
        select: ['id'],
    });
    return role?.id ?? null;
}

export default () => ({
    async createSupporterCheckoutSession({userId, userEmail, origin}: CreateSessionArgs) {
        let supporterPriceId: string | null = null;

        try {
            supporterPriceId = await (strapi.service('api::billing-setting.billing-setting') as any).getOrCreateActiveStripePriceId();
        } catch (error: any) {
            strapi.log.warn(`Failed to resolve supporter price from billing settings: ${error.message}`);
            supporterPriceId = process.env.SUPPORTER_PRICE_ID || null;
        }

        if (!supporterPriceId) {
            throw new Error('No active supporter Stripe price configured. Update Billing Settings in Strapi.');
        }

        const safeOrigin = process.env.FRONTEND_ORIGIN || 'http://localhost:3000';

        const successUrl = `${safeOrigin}/support?type=subscription&response=success`
        const cancelUrl = `${safeOrigin}/support?type=subscription&response=cancel`;

        const stripe = getStripe();

        const session = await stripe.checkout.sessions.create({
            mode: 'subscription',
            payment_method_types: ['card', 'bancontact', 'ideal'],
            line_items: [{price: supporterPriceId, quantity: 1}],
            success_url: successUrl,
            cancel_url: cancelUrl,
            customer_email: userEmail || undefined,
            metadata: {userId: String(userId)},
            subscription_data: {
                metadata: {userId: String(userId)},
            },
        });

        return {sessionId: session.id, url: session.url};
    },

    async createDonationCheckoutSession({userId, userEmail, userName, amount, origin}: CreateDonationSessionArgs) {
        const safeOrigin = process.env.FRONTEND_ORIGIN;

        const successUrl = `${safeOrigin}/support?type=donation&response=success`;
        const cancelUrl = `${safeOrigin}/support?type=donation&response=cancel`;

        const stripe = getStripe();

        // Convert amount from Euro to cents for Stripe
        // e.g., €10.00 becomes 1000 cents
        const amountInCents = Math.round(amount * 100);

        const session = await stripe.checkout.sessions.create({
            mode: 'payment',
            payment_method_types: ['card', 'bancontact', 'ideal'],
            line_items: [{
                price_data: {
                    currency: 'eur',
                    product_data: {
                        name: 'One time Donation',
                        description: 'Support our radio station',
                    },
                    unit_amount: amountInCents,
                },
                quantity: 1,
            }],
            success_url: successUrl,
            cancel_url: cancelUrl,
            customer_email: userEmail || undefined,
            metadata: {
                userId: String(userId),
                userName: userName || 'Anonymous',
                donationType: 'one-time',
                amountInEuros: String(amount),
            },
        });

        return {sessionId: session.id, url: session.url};
    },

    async createDonationRecord(args: {
        userId: string | number;
        userEmail: string;
        userName: string;
        amount: number;
        paymentIntentId: string;
    }) {
        const {userId, userEmail, userName, amount, paymentIntentId} = args;

        // Check if donation already exists
        const existing = await strapi.db.query('api::donation.donation').findOne({
            where: {stripe_payment_intent_id: paymentIntentId},
        });

        if (existing) {
            strapi.log.info(`Donation with payment intent ${paymentIntentId} already exists`);
            return {ok: true, alreadyExists: true};
        }

        // Create new donation record
        await strapi.entityService.create('api::donation.donation', {
            data: {
                userId,
                amount,
                donor_email: userEmail,
                donor_name: userName,
                stripe_payment_intent_id: paymentIntentId,
                processed_at: new Date().toISOString(),
                publishedAt: new Date().toISOString(),
            },
        });

        strapi.log.info(`Created donation record for user ${userId} with amount ${amount}`);
        return {ok: true, alreadyExists: false};
    },

    async upsertSubscriptionAndSyncStrapiRole(args: {
        stripe: Stripe;
        userId: string;
        subscription: Stripe.Subscription;
        supporterStatus: SupporterStatus;
    }) {
        const {userId, subscription: sub, supporterStatus} = args;

        const {periodStartSec, periodEndSec} = getPeriodFromSubscription(sub);

        // Check if subscription already exists
        const existing = await strapi.db.query('api::subscription.subscription').findOne({
            where: {stripe_subscription_id: sub.id},
        });

        const payload = {
            user_id: userId,
            stripe_subscription_id: sub.id,
            stripe_customer_id: extractCustomerId(sub),
            supporter_status: supporterStatus,
            cancel_at_period_end: Boolean(sub.cancel_at_period_end),
            period_start: toIsoFromUnixSeconds(periodStartSec),
            period_end: toIsoFromUnixSeconds(periodEndSec),
            price: computePrice(sub),
        };

        if (existing) {
            // Update existing subscription
            await strapi.entityService.update('api::subscription.subscription', existing.id, {
                data: payload,
            });
        } else {
            // Create new subscription
            await strapi.entityService.create('api::subscription.subscription', {
                data: payload,
            });
        }

        const supporterRoleId = await findStrapiRoleIdByName('Supporter');
        const authenticatedRoleId = await findStrapiRoleIdByName('Authenticated');
        strapi.log.info(`supporterRoleId: ${supporterRoleId}`)
        strapi.log.info(`authenticatedRoleId: ${authenticatedRoleId}`)

        if (!supporterRoleId) throw new Error('Missing Strapi role: Supporter');
        if (!authenticatedRoleId) throw new Error('Missing Strapi role: Authenticated');

        const targetRoleId = supporterStatus === 'ACTIVE' ? supporterRoleId : authenticatedRoleId;

        await strapi.entityService.update('plugin::users-permissions.user', userId as any, {
            data: {role: targetRoleId},
        });

        return {ok: true};
    },

    async cancelUserSubscription(args: { userId: string | number }) {
        const {userId} = args;

        // Find active subscription for this user
        const subscription = await strapi.db.query('api::subscription.subscription').findOne({
            where: {user_id: userId},
            orderBy: {createdAt: 'desc'},
        });

        if (!subscription) {
            return {success: false, message: 'No active subscription found'};
        }

        const stripeSubscriptionId = subscription.stripe_subscription_id;
        if (!stripeSubscriptionId) {
            return {success: false, message: 'No Stripe subscription ID found'};
        }

        try {
            const stripe = getStripe();

            // Cancel subscription at period end (doesn't cancel immediately, user keeps access until end of period)
            const canceledSubscription = await stripe.subscriptions.update(stripeSubscriptionId, {
                cancel_at_period_end: true,
            });

            strapi.log.info(`[Service] Cancelled subscription ${stripeSubscriptionId} for user ${userId}`);

            // Update local subscription record
            await strapi.entityService.update('api::subscription.subscription', subscription.id, {
                data: {
                    cancel_at_period_end: true,
                },
            });

            // Note: We don't change the user role yet - they keep supporter status until period ends
            // The webhook will handle role change when subscription actually ends

            return {
                success: true,
                cancelAtPeriodEnd: true,
                periodEnd: subscription.period_end,
            };
        } catch (error: any) {
            strapi.log.error(`[Service] Error cancelling subscription: ${error.message}`);
            return {success: false, message: error.message || 'Failed to cancel subscription in Stripe'};
        }
    },

    async createCustomerPortalSession(args: {
        userId: string | number;
        origin?: string | null;
    }) {
        const {userId, origin} = args;

        // Find user's subscription to get stripe_customer_id
        const subscription = await strapi.db.query('api::subscription.subscription').findOne({
            where: {user_id: userId},
            orderBy: {createdAt: 'desc'},
        });

        if (!subscription || !subscription.stripe_customer_id) {
            return {
                success: false,
                message: 'No active subscription or Stripe customer found. You need to be a supporter to access the customer portal.'
            };
        }

        const stripeCustomerId = subscription.stripe_customer_id;
        const safeOrigin = process.env.FRONTEND_ORIGIN || 'http://localhost:3000';
        const returnUrl = `${safeOrigin}/support`;

        try {
            const stripe = getStripe();

            // Create Stripe customer portal session
            const session = await stripe.billingPortal.sessions.create({
                customer: stripeCustomerId,
                return_url: returnUrl,
            });

            strapi.log.info(`[Service] Created customer portal session for user ${userId}, customer ${stripeCustomerId}`);

            return {
                success: true,
                url: session.url
            };
        } catch (error: any) {
            strapi.log.error(`[Service] Error creating customer portal session: ${error.message}`);
            return {
                success: false,
                message: error.message || 'Failed to create customer portal session'
            };
        }
    },
});