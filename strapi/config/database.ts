// config/database.ts
export default ({ env }) => ({
    connection: {
        client: env('DATABASE_CLIENT', 'postgres'), // Explicitly default to postgres
        connection: {
            connectionString: env('DATABASE_URL'),
            host: env('DATABASE_HOST', 'localhost'),
            port: env.int('DATABASE_PORT', 5432),
            database: env('DATABASE_NAME', 'postgres'),
            user: env('DATABASE_USERNAME', 'postgres'),
            password: env('DATABASE_PASSWORD', 'your-super-secret-and-long-postgres-password'),
            schema: env('DATABASE_SCHEMA', 'strapi'),
            ssl: env.bool('DATABASE_SSL', false) && {
                rejectUnauthorized: env.bool('DATABASE_SSL_REJECT_UNAUTHORIZED', false),
            },
        },
        pool: {
            min: env.int('DATABASE_POOL_MIN', 0),
            max: env.int('DATABASE_POOL_MAX', 2),
        },
    },
});