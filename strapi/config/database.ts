import type { Core } from '@strapi/strapi';

export default ({ env }: Core.Config.Shared.ConfigParams) => ({
    connection: {
        client: env('DATABASE_CLIENT', 'postgres'),
        connection: {
            connectionString: env('DATABASE_URL', ''),
            host: env('DATABASE_HOST', 'localhost'),
            port: env.int('DATABASE_PORT', 5432),
            database: env('DATABASE_NAME', 'postgres'),
            user: env('DATABASE_USERNAME', 'postgres'),
            password: env('DATABASE_PASSWORD', 'your-super-secret-and-long-postgres-password'),
            schema: env('DATABASE_SCHEMA', 'strapi'),
            ssl: env.bool('DATABASE_SSL', false)
                ? {
                    rejectUnauthorized: env.bool('DATABASE_SSL_REJECT_UNAUTHORIZED', false),
                }
                : false,
        },
        pool: {
            min: env.int('DATABASE_POOL_MIN', 0),
            max: env.int('DATABASE_POOL_MAX', 2),
        },
        acquireConnectionTimeout: env.int('DATABASE_CONNECTION_TIMEOUT', 60000),
    },
});