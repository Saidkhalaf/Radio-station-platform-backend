import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => {
  const isCloudCronEnabled = Boolean(env('CLOUD_CRONJOB_API_TOKEN')) && Boolean(env('CLOUD_CRONJOB_API_URL'));

  return {
    'users-permissions': {
      config: {
        register: {
          allowedFields: ['first_name', 'last_name', 'phone_number'],
        },
      },
    },
    // Prevent build failures on Strapi Cloud when env vars are not set
    'cloud-cronjob-runner': {
      enabled: isCloudCronEnabled,
      config: isCloudCronEnabled
        ? {
            apiToken: env('CLOUD_CRONJOB_API_TOKEN'),
            apiUrl: env('CLOUD_CRONJOB_API_URL'),
          }
        : undefined,
    },
  };
};

export default config;