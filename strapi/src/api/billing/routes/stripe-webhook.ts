export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/stripe/webhook',
            handler: 'stripe-webhook.handle',
            config: {
                auth: false
            },
        },
    ],
};