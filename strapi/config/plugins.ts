import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => ({
    'users-permissions': {
        config: {
            register: {
                allowedFields: ['first_name', 'last_name', 'phone_number'],
            },
        },
    },

    'cloud-cronjob-runner': {
        enabled: true,
        config: {
            apiUrl: env('API_URL'),
            apiToken: env('API_TOKEN'),
        },
    },
});

export default config;