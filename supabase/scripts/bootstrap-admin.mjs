// How to run --> npm init -y ; npm install dotenv ; npm run  bootstrap:admin
import "dotenv/config";

const {
    SUPABASE_URL,
    SUPABASE_SERVICE_ROLE_KEY: KEY,
    ADMIN_EMAIL,
    ADMIN_PASSWORD,
    ADMIN_USERNAME = "admin_user",
    ADMIN_FIRSTNAME = "Admin",
    ADMIN_LASTNAME = "User",
    ADMIN_PHONE = "+32470000000",
} = process.env;

if (!SUPABASE_URL || !KEY || !ADMIN_EMAIL || !ADMIN_PASSWORD) {
    console.error("Missing env vars: SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, ADMIN_EMAIL, ADMIN_PASSWORD");
    process.exit(1);
}

const headers = {
    apikey: KEY,
    Authorization: `Bearer ${KEY}`,
    "Content-Type": "application/json",
};

async function request(path, opts = {}) {
    const res = await fetch(`${SUPABASE_URL}${path}`, { ...opts, headers: { ...headers, ...(opts.headers || {}) } });
    const text = await res.text();
    const data = text ? (() => { try { return JSON.parse(text); } catch { return text; } })() : null;
    if (!res.ok) throw new Error(`HTTP ${res.status}: ${typeof data === "string" ? data : JSON.stringify(data)}`);
    return data;
}

async function getOrCreateAdminAuthUserId() {
    const { users = [] } = await request(`/auth/v1/admin/users?per_page=200`, { headers: { "Content-Type": undefined } });
    const existing = users.find((u) => (u.email || "").toLowerCase() === ADMIN_EMAIL.toLowerCase());
    if (existing) return existing.id;

    const created = await request(`/auth/v1/admin/users`, {
        method: "POST",
        body: JSON.stringify({ email: ADMIN_EMAIL, password: ADMIN_PASSWORD, email_confirm: true }),
    });
    return created.id;
}

async function upsertProfile(userId) {
    return request(`/rest/v1/users?id=eq.${userId}`, {
        method: "POST",
        headers: { Prefer: "resolution=merge-duplicates" },
        body: JSON.stringify({
            id: userId,
            username: ADMIN_USERNAME,
            firstName: ADMIN_FIRSTNAME,
            lastName: ADMIN_LASTNAME,
            email: ADMIN_EMAIL,
            phone_number: ADMIN_PHONE,
        }),
    });
}

async function ensureAdminRole(userId) {
    return request(`/rest/v1/user_roles`, {
        method: "POST",
        headers: { Prefer: "resolution=ignore-duplicates" },
        body: JSON.stringify({ userId, role: "ADMIN" }),
    });
}

(async () => {
    const userId = await getOrCreateAdminAuthUserId();
    await Promise.all([upsertProfile(userId), ensureAdminRole(userId)]);
    console.log(`Admin ready: ${ADMIN_EMAIL} (auth user id: ${userId})`);
})().catch((e) => {
    console.error("bootstrap-admin failed:", e.message);
    process.exit(1);
});
