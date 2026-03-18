import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => {
    const apiUrl = process.env.API_URL || env('API_URL');
    const apiToken = process.env.API_TOKEN || env('API_TOKEN');

    const hasCronConfig = Boolean(apiUrl && apiToken);

    if (!hasCronConfig) {
        console.warn('[cloud-cronjob-runner] Disabled: API_URL or API_TOKEN is missing.');
    }

    return {
        'users-permissions': {
            config: {
                register: {
                    allowedFields: ['first_name', 'last_name', 'phone_number'],
                },
            },
        },

        'cloud-cronjob-runner': hasCronConfig
            ? {
                enabled: true,
                config: {
                    apiUrl,
                    apiToken,
                },
            }
            : {
                enabled: false,
            },
    };
};

export default config;