import type { Core } from '@strapi/strapi';

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Plugin => {
  const tokenFromEnv = env('CLOUD_CRONJOB_API_TOKEN');
  const urlFromEnv = env('CLOUD_CRONJOB_API_URL');
  const isCloudCronEnabled = Boolean(tokenFromEnv) && Boolean(urlFromEnv);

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

  // Always declare cloud-cronjob-runner with safe defaults so its validator passes
  // even when the plugin is disabled on Cloud builds without env vars.
  plugins['cloud-cronjob-runner'] = {
    enabled: isCloudCronEnabled,
    config: {
      // Provide non-empty defaults to satisfy required-field validation
      apiToken: tokenFromEnv || 'DUMMY_TOKEN',
      apiUrl: urlFromEnv || 'https://example.invalid',
    },
  } as any;

  return plugins;
};

export default config;