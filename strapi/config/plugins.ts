import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => {
    const apiUrl = env('API_URL');
    const apiToken = env('API_TOKEN');

    console.log('--- cloud-cronjob-runner env check ---');
    console.log('API_URL exists:', !!apiUrl);
    console.log('API_TOKEN exists:', !!apiToken);
    console.log('API_URL preview:', apiUrl ? `${apiUrl.substring(0, 40)}...` : 'undefined');
    console.log('API_TOKEN preview:', apiToken ? `${apiToken.substring(0, 8)}...` : 'undefined');
    console.log('--------------------------------------');

    return {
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
                apiUrl,
                apiToken,
            },
        },
    };
};

export default config;