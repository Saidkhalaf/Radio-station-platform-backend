# Swagger Docs (Strapi 5)

### When adding a new endpoint

Regenerate the OpenAPI spec so the new route appears in Swagger.

```bash
npm run strapi openapi generate -- --output ./public/swagger-spec.json
```

### Running the project

Start Strapi and open the Swagger page.

```bash
npm run develop
```

Open: `http://localhost:1337/openapi.html`
