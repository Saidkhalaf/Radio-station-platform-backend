import type Stripe from 'stripe';

type SupporterStatus = 'ACTIVE' | 'PAST_DUE' | 'CANCELED';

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
        where: { name: roleName },
        select: ['id'],
    });
    return role?.id ?? null;
}

export default () => ({
    async upsertSubscriptionAndSyncStrapiRole(args: {
        stripe: Stripe;
        userId: string;
        subscription: Stripe.Subscription;
        supporterStatus: SupporterStatus;
    }) {
        const { userId, subscription: sub, supporterStatus } = args;

        const { periodStartSec, periodEndSec } = getPeriodFromSubscription(sub);

        const payload = {
            userId,
            stripe_subscription_id: sub.id,
            stripe_customer_id: extractCustomerId(sub),
            supporter_status: supporterStatus,
            cancel_at_period_end: Boolean(sub.cancel_at_period_end),
            period_start: toIsoFromUnixSeconds(periodStartSec),
            period_end: toIsoFromUnixSeconds(periodEndSec),
            price: computePrice(sub),
        };

        await strapi.db
            .connection('strapi.subscriptions')
            .insert(payload)
            .onConflict('stripe_subscription_id')
            .merge(payload);

        const supporterRoleId = await findStrapiRoleIdByName('Supporter');
        const authenticatedRoleId = await findStrapiRoleIdByName('Authenticated');

        if (!supporterRoleId) throw new Error('Missing Strapi role: Supporter');
        if (!authenticatedRoleId) throw new Error('Missing Strapi role: Authenticated');

        const targetRoleId = supporterStatus === 'ACTIVE' ? supporterRoleId : authenticatedRoleId;

        await strapi.entityService.update('plugin::users-permissions.user', userId as any, {
            data: { role: targetRoleId },
        });

        return { ok: true };
    },
});