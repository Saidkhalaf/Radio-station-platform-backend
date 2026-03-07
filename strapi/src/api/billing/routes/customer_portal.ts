export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/customer-portal',
            handler: 'billing.getCustomerPortalSession',
            config: {
                auth: false,
            },
        },
    ],
};
