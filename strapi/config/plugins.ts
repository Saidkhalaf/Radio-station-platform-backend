import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => ({
    'users-permissions': {
        config: {
            register: {
                allowedFields: ['first_name', 'last_name', 'phone_number'],
            },
        },
    },
});

export default config;