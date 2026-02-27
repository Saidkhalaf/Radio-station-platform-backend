# Supabase Database

This Supabase project is used **only for database purposes** and contains **no backend code or Edge Functions**.

The database is used by **Strapi**, which handles the backend logic. Strapi is currently connected to a **Supabase Cloud project**.

This repository exists as a **local backup and recovery option** in case of issues with the cloud database.

---

## Running Supabase Locally

The Supabase stack can be started locally using Docker.

### 1. Navigate to the Supabase folder

```bash
cd supabase
```

### 2. Create the environment file

Copy the example environment file:

```bash
cp .env.example .env
```

This file contains the configuration required for the local Supabase services.

### 3. Start the Supabase stack

Run:

```bash
docker compose up -d
```

Docker will automatically pull all required images and start the Supabase services.

### 4. Access the Supabase Dashboard

Once the containers are running, open:

```
http://localhost:8000
```

Login with the credentials defined in the `.env` file:

```
Username: supabase
Password: this_password_is_insecure_and_should_be_updated
```

### 5. Stop the services

To stop the local Supabase stack:

```bash
docker compose down
```
