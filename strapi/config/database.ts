import path from 'path';
import type { Core } from '@strapi/strapi';

console.log('--- ENV CHECK START ---');
console.log('NODE_ENV:', process.env.NODE_ENV);

console.log('DATABASE_CLIENT:', process.env.DATABASE_CLIENT);
console.log('DATABASE_HOST:', process.env.DATABASE_HOST);
console.log('DATABASE_PORT:', process.env.DATABASE_PORT);
console.log('DATABASE_NAME:', process.env.DATABASE_NAME);
console.log('DATABASE_USERNAME:', process.env.DATABASE_USERNAME);
console.log('DATABASE_PASSWORD exists:', !!process.env.DATABASE_PASSWORD);
console.log('DATABASE_SSL:', process.env.DATABASE_SSL);

console.log('--- ENV CHECK END ---');

const config = ({ env }: Core.Config.Shared.ConfigParams): Core.Config.Database => {
    const isProduction = env('NODE_ENV', 'development') === 'production';

    const hasPostgresEnv =
        Boolean(env('DATABASE_URL')) ||
        (Boolean(env('DATABASE_HOST')) &&
            Boolean(env('DATABASE_NAME')) &&
            Boolean(env('DATABASE_USERNAME')));

    if (isProduction || hasPostgresEnv) {
        return {
            connection: {
                client: 'postgres',
                connection: {
                    connectionString: env('DATABASE_URL', ''),
                    host: env('DATABASE_HOST', '127.0.0.1'),
                    port: env.int('DATABASE_PORT', 5432),
                    database: env('DATABASE_NAME', 'postgres'),
                    user: env('DATABASE_USERNAME', 'postgres'),
                    password: env(
                        'DATABASE_PASSWORD',
                        'your-super-secret-and-long-postgres-password'
                    ),
                    schema: env('DATABASE_SCHEMA', 'strapi'),
                    ssl: env.bool('DATABASE_SSL', false)
                        ? {
                            key: env('DATABASE_SSL_KEY', undefined),
                            cert: env('DATABASE_SSL_CERT', undefined),
                            ca: env('DATABASE_SSL_CA', undefined),
                            capath: env('DATABASE_SSL_CAPATH', undefined),
                            cipher: env('DATABASE_SSL_CIPHER', undefined),
                            rejectUnauthorized: env.bool(
                                'DATABASE_SSL_REJECT_UNAUTHORIZED',
                                false
                            ),
                        }
                        : false,
                },
                pool: {
                    min: env.int('DATABASE_POOL_MIN', 0),
                    max: env.int('DATABASE_POOL_MAX', 2),
                },
                acquireConnectionTimeout: env.int(
                    'DATABASE_CONNECTION_TIMEOUT',
                    60000
                ),
            },
        };
    }

    return {
        connection: {
            client: 'sqlite',
            connection: {
                filename: path.join(
                    __dirname,
                    '..',
                    '..',
                    env('DATABASE_FILENAME', '.tmp/data.db')
                ),
            } as unknown as Core.Config.Database['connection']['connection'],
            useNullAsDefault: true,
            acquireConnectionTimeout: env.int(
                'DATABASE_CONNECTION_TIMEOUT',
                60000
            ),
        },
    };
};

export default config;