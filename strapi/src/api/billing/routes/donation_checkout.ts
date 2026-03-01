export default {
    routes: [
        {
            method: 'POST',
            path: '/billing/donation/checkout-session',
            handler: 'billing.createDonationCheckoutSession',
        },
    ],
};