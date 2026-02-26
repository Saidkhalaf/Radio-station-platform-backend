// strapi/src/api/billing/services/billing.ts
import Stripe from 'stripe';

type CreateSessionArgs = {
    userId: string | number;
    userEmail?: string | null;
    origin?: string | null;
};

function getStripe(): Stripe {
    const key = process.env.STRIPE_SECRET_KEY;
    if (!key) throw new Error('Missing STRIPE_SECRET_KEY');

    return new Stripe(key, {
        apiVersion: '2026-02-25.clover',
    });
}

export default () => ({
    async createSupporterCheckoutSession({ userId, userEmail, origin }: CreateSessionArgs) {
        const supporterPriceId = process.env.SUPPORTER_PRICE_ID;
        if (!supporterPriceId) throw new Error('Missing SUPPORTER_PRICE_ID');

        const safeOrigin = origin || process.env.FRONTEND_ORIGIN || 'http://localhost:3000';

        const successUrl = `${safeOrigin}/supporter/success?session_id={CHECKOUT_SESSION_ID}`;
        const cancelUrl = `${safeOrigin}/supporter/cancel`;

        const stripe = getStripe();

        const session = await stripe.checkout.sessions.create({
            mode: 'subscription',
            payment_method_types: ['card', 'bancontact', 'ideal'],
            line_items: [{ price: supporterPriceId, quantity: 1 }],
            success_url: successUrl,
            cancel_url: cancelUrl,
            customer_email: userEmail || undefined,
            metadata: { userId: String(userId) },
            subscription_data: {
                metadata: { userId: String(userId) }, // ensures webhook events include userId
            },
        });

        return { sessionId: session.id, url: session.url };
    },
});