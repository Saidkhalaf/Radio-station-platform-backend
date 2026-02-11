
# Team Workflow (Very Important)

### When someone changes schema in UI:

Run:

```bash
docker exec -it directus npx directus schema snapshot /directus/schema.yaml
```

Commit updated `schema.yaml`.

Push branch.

---

### When someone pulls new branch:

They run:

```bash
docker compose down
docker compose up -d
```

Directus reads `schema.yaml` and applies it.

Everyone synced.

