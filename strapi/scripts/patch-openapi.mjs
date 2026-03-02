import fs from "node:fs";

const specPath = "./public/swagger-spec.json";
const customDir = "./openapi";

const spec = JSON.parse(fs.readFileSync(specPath, "utf8"));

/* server without /api so paths show /api */
spec.servers = [{ url: "http://localhost:1337" }];

/* ensure components */
spec.components ??= {};
spec.components.schemas ??= {};
spec.components.securitySchemes ??= {};

/* JWT auth */
spec.components.securitySchemes.bearerAuth = {
    type: "http",
    scheme: "bearer",
    bearerFormat: "JWT",
};
spec.security = [{ bearerAuth: [] }];

/* schemas */
spec.components.schemas.RegisterRequest = {
    type: "object",
    required: ["username", "email", "password"],
    properties: {
        username: { type: "string", example: "omarhammad" },
        email: { type: "string", example: "omar@example.com" },
        password: { type: "string", example: "StrongPassword123" },
        first_name: { type: "string", example: "Omar" },
        last_name: { type: "string", example: "Hammad" },
        phone_number: { type: "string", example: "+32465358794" },
    },
};

spec.components.schemas.LoginRequest = {
    type: "object",
    required: ["identifier", "password"],
    properties: {
        identifier: { type: "string", example: "omar@example.com" },
        password: { type: "string", example: "StrongPassword123" },
    },
};

spec.components.schemas.AuthResponse = {
    type: "object",
    properties: {
        jwt: { type: "string" },
        user: { type: "object" },
    },
};

/* ensure paths */
spec.paths ??= {};

/* prefix all existing paths with /api */
const updatedPaths = {};
for (const [p, v] of Object.entries(spec.paths)) {
    const path = p.startsWith("/api") ? p : `/api${p}`;
    updatedPaths[path] = v;
}
spec.paths = updatedPaths;

/* register endpoint */
spec.paths["/api/auth/local/register"] = {
    post: {
        tags: ["Auth"],
        summary: "Register user",
        security: [],
        requestBody: {
            required: true,
            content: {
                "application/json": {
                    schema: { $ref: "#/components/schemas/RegisterRequest" },
                },
            },
        },
        responses: {
            "200": {
                description: "User registered",
                content: {
                    "application/json": {
                        schema: { $ref: "#/components/schemas/AuthResponse" },
                    },
                },
            },
        },
    },
};

/* login endpoint */
spec.paths["/api/auth/local"] = {
    post: {
        tags: ["Auth"],
        summary: "Login user",
        security: [],
        requestBody: {
            required: true,
            content: {
                "application/json": {
                    schema: { $ref: "#/components/schemas/LoginRequest" },
                },
            },
        },
        responses: {
            "200": {
                description: "User authenticated",
                content: {
                    "application/json": {
                        schema: { $ref: "#/components/schemas/AuthResponse" },
                    },
                },
            },
        },
    },
};

/* load custom endpoint specs automatically */
if (fs.existsSync(customDir)) {
    const files = fs.readdirSync(customDir);

    for (const file of files) {
        if (!file.endsWith(".json")) continue;

        const custom = JSON.parse(
            fs.readFileSync(`${customDir}/${file}`, "utf8")
        );

        if (custom.paths) {
            for (const [p, v] of Object.entries(custom.paths)) {
                const path = p.startsWith("/api") ? p : `/api${p}`;
                spec.paths[path] = v;
            }
        }

        if (custom.components?.schemas) {
            spec.components.schemas = {
                ...spec.components.schemas,
                ...custom.components.schemas,
            };
        }
    }
}

/* auto-fix request bodies for known endpoints */
if (spec.paths["/api/billing/donation/checkout-session"]?.post) {
    const post = spec.paths["/api/billing/donation/checkout-session"].post;

    if (!post.requestBody) {
        post.requestBody = {
            required: true,
            content: {
                "application/json": {
                    schema: {
                        type: "object",
                        required: ["amount"],
                        properties: {
                            amount: {
                                type: "number",
                                example: 10.0,
                                description: "Donation amount in EUR"
                            }
                        }
                    }
                }
            }
        };
    }
}

fs.writeFileSync(specPath, JSON.stringify(spec, null, 2));
console.log("✅ Patched OpenAPI spec with JWT + /api prefix");