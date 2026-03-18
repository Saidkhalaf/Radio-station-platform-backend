import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => {
  const isCloudCronEnabled = Boolean(env('CLOUD_CRONJOB_API_TOKEN')) && Boolean(env('CLOUD_CRONJOB_API_URL'));

  // Base plugins config
  const plugins: Core.Config.Plugin = {
    'users-permissions': {
      config: {
        register: {
          allowedFields: ['first_name', 'last_name', 'phone_number'],
        },
      },
    },
  };

  // Only add cloud-cronjob-runner to the config when both env vars are present.
  // This avoids the plugin's validator from running at all during Cloud builds
  // when the variables are missing.
  if (isCloudCronEnabled) {
    plugins['cloud-cronjob-runner'] = {
      enabled: true,
      config: {
        apiToken: env('CLOUD_CRONJOB_API_TOKEN'),
        apiUrl: env('CLOUD_CRONJOB_API_URL'),
      },
    } as any;
  }

  return plugins;
};

export default config;