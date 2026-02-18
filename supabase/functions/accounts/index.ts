// supabase/functions/accounts/index.ts
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
if (!SUPABASE_URL || !SUPABASE_ANON_KEY) throw new Error("Missing SUPABASE_URL or SUPABASE_ANON_KEY");

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "GET,PATCH,PUT,OPTIONS",
};

const res = (body: unknown, status = 200) => Response.json(body, { status, headers: cors });

const tokenFrom = (req: Request) =>
    req.headers.get("Authorization")?.match(/^Bearer\s+(.+)$/i)?.[1] ?? null;

const isStr = (v: unknown): v is string => typeof v === "string";

const prettyDbError = (msg: string) => {
  const m = msg.toLowerCase();
  if (m.includes("users_username_len_chk")) return "Username must be between 3 and 30 characters.";
  if (m.includes("users_username_format_chk")) return "Username can only contain letters, numbers, and underscores.";
  if (m.includes("users_username_key") || (m.includes("duplicate key") && m.includes("username")))
    return "Username is already taken.";
  if (m.includes("uq_users_email")) return "Email is already in use.";
  if (m.includes("users_phone_e164_chk")) return "Phone number must be in E.164 format (example: +32470123456).";
  if (m.includes("uq_users_phone")) return "Phone number is already in use.";
  if (m.includes("users_firstname_len_chk")) return "First name is too long (max 100 characters).";
  if (m.includes("users_lastname_len_chk")) return "Last name is too long (max 100 characters).";
  return msg;
};


const route = (req: Request) => {
  const { pathname } = new URL(req.url);

  const p = pathname
      .replace(/^\/functions\/v1\/accounts/, "")
      .replace(/^\/accounts/, "");

  if (p === "" || p === "/") return "/";
  return p.endsWith("/") ? p.slice(0, -1) : p;
};

Deno.serve(async (req: Request): Promise<Response> => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });

  const path = route(req);
  const token = tokenFrom(req);
  if (!token) return res({ error: "Unauthorized" }, 401);

  // User-scoped client so RLS is enforced
  const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${token}` } },
  });
  const { data: auth, error: authErr } = await supabase.auth.getUser();
  if (authErr || !auth.user) return res({ error: "Invalid token" }, 401);

  const userId = auth.user.id;

  // GET /accounts/me
  if (req.method === "GET" && path === "/me") {
    const { data, error } = await supabase
        .from("users")
        .select('id, username, "firstName", "lastName", email, phone_number')
        .eq("id", userId)
        .single();

    if (error) return res({ error: prettyDbError(error.message) }, 400);
    return res(data, 200);
  }

  // PATCH|PUT /accounts/me
  if ((req.method === "PATCH" || req.method === "PUT") && path === "/me") {
    const b = (await req.json().catch(() => ({}))) as Record<string, unknown>;

    const payload = {
      ...(isStr(b.username) ? { username: b.username } : {}),
      ...(isStr(b.firstName) ? { ["firstName"]: b.firstName } : {}),
      ...(isStr(b.lastName) ? { ["lastName"]: b.lastName } : {}),
      ...(isStr(b.phone_number) ? { phone_number: b.phone_number } : {}),
    };

    if (!Object.keys(payload).length) return res({ error: "No valid fields provided" }, 400);

    const { data, error } = await supabase
        .from("users")
        .update(payload)
        .eq("id", userId)
        .select('id, username, "firstName", "lastName", email, phone_number')
        .single();

    if (error) return res({ error: prettyDbError(error.message) }, 400);
    return res(data, 200);
  }

  return res({ error: "Not found" }, 404);
});
