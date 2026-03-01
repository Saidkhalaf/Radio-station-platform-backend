export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/subscription/cancel',
            handler: 'billing.cancelSubscription',
            config: {
                auth: false,
            },
        },
    ],
};
