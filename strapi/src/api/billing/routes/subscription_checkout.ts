export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/subscription/checkout-session',
            handler: 'billing.createSubscriptionCheckoutSession',
            config: {
                auth: false,
            },
        },
    ],
};