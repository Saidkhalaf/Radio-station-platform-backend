import Stripe from 'stripe';

type SupporterStatus = 'ACTIVE' | 'PAST_DUE' | 'CANCELED';

function mapStripeStatusToSupporterStatus(stripeStatus: string): SupporterStatus {
    switch (stripeStatus) {
        case 'active':
        case 'trialing':
            return 'ACTIVE';
        case 'past_due':
        case 'unpaid':
        case 'incomplete':
        case 'incomplete_expired':
            return 'PAST_DUE';
        case 'canceled':
            return 'CANCELED';
        default:
            return 'PAST_DUE';
    }
}

function getInvoiceSubscriptionId(invoice: Stripe.Invoice): string | null {
    const subFromParent = invoice.parent?.subscription_details?.subscription;

    if (typeof subFromParent === 'string') return subFromParent;
    if (subFromParent && typeof subFromParent === 'object' && 'id' in subFromParent) {
        return (subFromParent as { id: string }).id;
    }

    // Optional legacy fallback if older payloads still include invoice.subscription
    const legacy = (invoice as any).subscription as string | { id: string } | null | undefined;
    if (typeof legacy === 'string') return legacy;
    if (legacy && typeof legacy === 'object' && typeof legacy.id === 'string') return legacy.id;

    return null;
}

async function handleSubscriptionEvents(event: Stripe.Event, stripe: Stripe, ctx: any): Promise<boolean> {
    if (
        event.type === 'customer.subscription.created' ||
        event.type === 'customer.subscription.updated' ||
        event.type === 'customer.subscription.deleted'
    ) {
        const sub = event.data.object as Stripe.Subscription;

        const userId =
            (sub.metadata?.userId as string | undefined) ||
            (sub.metadata?.userid as string | undefined) ||
            '';

        if (!userId) {
            ctx.body = { received: true, warning: 'missing_userId_metadata' };
            return true;
        }

        const supporterStatus = mapStripeStatusToSupporterStatus(sub.status ?? 'unknown');

        await strapi.service('api::billing.billing').upsertSubscriptionAndSyncStrapiRole({
            stripe,
            userId,
            subscription: sub,
            supporterStatus,
        });

        ctx.body = { received: true };
        return true;
    }

    if (event.type === 'invoice.payment_failed') {
        const invoice = event.data.object as Stripe.Invoice;

        const subId = getInvoiceSubscriptionId(invoice);
        if (!subId) {
            ctx.body = { received: true, warning: 'missing_subscription_id' };
            return true;
        }

        const sub = await stripe.subscriptions.retrieve(subId);

        const userId =
            (sub.metadata?.userId as string | undefined) ||
            (sub.metadata?.userid as string | undefined) ||
            '';

        if (!userId) {
            ctx.body = { received: true, warning: 'missing_userId_metadata' };
            return true;
        }

        const supporterStatus = mapStripeStatusToSupporterStatus(sub.status ?? 'unknown');

        await strapi.service('api::billing.billing').upsertSubscriptionAndSyncStrapiRole({
            stripe,
            userId,
            subscription: sub,
            supporterStatus,
        });

        ctx.body = { received: true };
        return true;
    }

    return false;
}

async function handleDonationEvents(event: Stripe.Event, ctx: any): Promise<boolean> {
    if (event.type === 'checkout.session.completed') {
        const session = event.data.object as Stripe.Checkout.Session;

        // Check if this is a one-time payment (donation)
        if (session.mode === 'payment' && session.metadata?.donationType === 'one-time') {
            const userId = session.metadata?.userId || '';
            const userName = session.metadata?.userName || 'Anonymous';
            const userEmail = session.customer_details?.email || session.customer_email || '';

            if (!userId || !userEmail) {
                ctx.body = { received: true, warning: 'missing_userId_or_email' };
                return true;
            }

            // Get payment intent ID
            const paymentIntentId = typeof session.payment_intent === 'string' 
                ? session.payment_intent 
                : session.payment_intent?.id;

            if (!paymentIntentId) {
                ctx.body = { received: true, warning: 'missing_payment_intent' };
                return true;
            }

            // Amount is in cents, convert to euros
            const amount = (session.amount_total || 0) / 100;

            // Create donation record
            await strapi.service('api::billing.billing').createDonationRecord({
                userId,
                userEmail,
                userName,
                amount,
                paymentIntentId,
            });

            ctx.body = { received: true };
            return true;
        }
    }

    return false;
}

function getRawBody(ctx: any): Buffer | string | null {
    // Strapi + includeUnparsed: true should store raw body here
    const unparsed = Symbol.for('unparsedBody');

    const fromSymbol = ctx?.request?.body?.[unparsed];
    if (fromSymbol) return fromSymbol;

    // Fallbacks some setups use (harmless to keep)
    const fromRawBody = ctx?.request?.rawBody;
    if (fromRawBody) return fromRawBody;

    return null;
}

export default {
    async handle(ctx: any) {
        const stripeSecretKey = process.env.STRIPE_SECRET_KEY;
        const webhookSecret = process.env.STRIPE_WEBHOOK_SECRET;

        if (!stripeSecretKey) return ctx.throw(500, 'Missing STRIPE_SECRET_KEY');
        if (!webhookSecret) return ctx.throw(500, 'Missing STRIPE_WEBHOOK_SECRET');

        const stripe = new Stripe(stripeSecretKey, { apiVersion: '2026-02-25.clover' });

        const sig = ctx.request.header['stripe-signature'];
        if (!sig) return ctx.throw(400, 'Missing stripe-signature header');

        const rawBody = getRawBody(ctx);
        if (!rawBody) return ctx.throw(400, 'Missing raw body (needed for Stripe signature verification)');

        let event: Stripe.Event;
        try {
            event = stripe.webhooks.constructEvent(rawBody, sig, webhookSecret);
        } catch (err: any) {
            return ctx.throw(400, `Webhook signature verification failed: ${err.message}`);
        }

        // Handle subscription events
        const subscriptionHandled = await handleSubscriptionEvents(event, stripe, ctx);
        if (subscriptionHandled) return;

        // Handle donation events
        const donationHandled = await handleDonationEvents(event, ctx);
        if (donationHandled) return;

        // Default response for unhandled events
        ctx.body = { received: true };
    },
};