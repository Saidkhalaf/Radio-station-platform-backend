## Database Backup (Strapi Schema)

To back up all Strapi data (roles, permissions, users, content, and settings), export the schema defined by `DATABASE_SCHEMA` from the database.

The database connection values are defined in the `.env` file:

```
DATABASE_HOST
DATABASE_PORT
DATABASE_NAME
DATABASE_USERNAME
DATABASE_PASSWORD
DATABASE_SCHEMA
```

Run the following command to create a backup:

```bash
pg_dump -n strapi "postgresql://strapi_user.tdwlxqyagmxaosxcqjbq:Strapi123@aws-1-eu-north-1.pooler.supabase.com:5432/postgres" > strapi_backup.sql
```
---