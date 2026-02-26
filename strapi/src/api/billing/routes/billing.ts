// strapi/src/api/billing/routes/billing.ts
export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/supporter/checkout-session',
            handler: 'billing.createSupporterCheckoutSession',
            config: {
                auth: {}, // requires Strapi Users & Permissions JWT
            },
        },
    ],
};