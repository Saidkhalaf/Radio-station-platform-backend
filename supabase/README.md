# Supabase Database

This Supabase project is used **only for database purposes** and contains **no backend code or Edge Functions**.

The database is used by **Strapi**, which handles the backend logic. Strapi is currently connected to a **Supabase Cloud project**.

This repository exists as a **local backup and recovery option** in case of issues with the cloud database.

---

# Running Supabase Locally

The Supabase stack can be started locally using Docker.

## 1. Navigate to the Supabase folder

```bash
cd supabase
````

## 2. Create the environment file

Copy the example environment file:

```bash
cp .env.example .env
```

This file contains the configuration required for the local Supabase services.

## 3. Start the Supabase stack

Run:

```bash
docker compose up -d
```

Docker will automatically pull all required images and start the Supabase services.

## 4. Access the Supabase Dashboard

Once the containers are running, open:

```
http://localhost:54323
```

This opens **Supabase Studio**.

## 5. Stop the services

To stop the local Supabase stack:

```bash
docker compose down
```

---

# Restoring the Strapi Database Backup

The repository contains a **database dump (`strapi_backup.sql`)** that can be used to initialize the local database.

This is useful when:

* the cloud database becomes unavailable
* the team needs a local copy for development
* recovery testing is required

The dump must be **prepared and loaded during database initialization**.

## Step 1 — Prepare the SQL dump

Run the following command to create a backup:

```bash
pg_dump -n strapi "postgresql://strapi_user.tdwlxqyagmxaosxcqjbq:Strapi123@aws-1-eu-north-1.pooler.supabase.com:5432/postgres" > strapi_backup.sql
```

Create a cleaned version of the backup file:

```bash
cp strapi_backup.sql strapi_backup.init.sql
```

Remove statements that may fail on the local Supabase Postgres instance:

```bash
sed -i '/transaction_timeout/d' strapi_backup.init.sql
sed -i 's/OWNER TO strapi_user/OWNER TO postgres/g' strapi_backup.init.sql
sed -i '/^CREATE ROLE /d' strapi_backup.init.sql
sed -i '/^ALTER ROLE /d' strapi_backup.init.sql
sed -i '/^\\restrict /d' strapi_backup.init.sql
sed -i '/^\\unrestrict /d' strapi_backup.init.sql
```

This ensures compatibility with the local database roles.

---

## Step 2 — Ensure the SQL file is mounted

The `docker-compose.yml` already mounts initialization scripts inside the database container.

Make sure this line exists inside the **db service volumes**:

```yaml
- ./strapi_backup.init.sql:/docker-entrypoint-initdb.d/init-scripts/100-strapi_backup.sql:Z
```

Postgres automatically executes `.sql` files inside `/docker-entrypoint-initdb.d` **when the database initializes for the first time**.

---

## Step 3 — Reset the database volume

The initialization scripts only run if the database directory is empty.

Stop the containers and remove the database volume:

```bash
docker compose down -v --remove-orphans
```

Remove the existing database files:

```bash
sudo rm -rf ./volumes/db/data
```

```bash
sudo mkdir -p ./volumes/db/data
```

⚠️ **Warning:**
This permanently deletes the local database.

---

## Step 4 — Start Supabase again

Start the stack:

```bash
docker compose up -d
```

After startup completes, the local Supabase instance will contain the restored database.

---

# Connecting Strapi to the Local Supabase Database

Strapi normally connects to the **Supabase Cloud database**.

To switch Strapi to the **local Supabase instance**, comment all envs of supabase cloud in .env file 

---