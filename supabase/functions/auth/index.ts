import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
if (!SUPABASE_URL || !SUPABASE_ANON_KEY) throw new Error("Missing SUPABASE_URL or SUPABASE_ANON_KEY");

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST,OPTIONS",
};

const res = (body: unknown, status = 200) => Response.json(body, { status, headers: cors });
const isStr = (v: unknown): v is string => typeof v === "string";

const route = (req: Request) => {
  const { pathname } = new URL(req.url);

  const p =
      pathname
          .replace(/^\/functions\/v1\/auth/, "")
          .replace(/^\/auth/, "");

  // Normalize empty and trailing slashes
  if (p === "" || p === "/") return "/";
  return p.endsWith("/") ? p.slice(0, -1) : p;
};

Deno.serve(async (req: Request): Promise<Response> => {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: cors });

  const path = route(req);

  const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

  // POST /auth/signup
  if (req.method === "POST" && path === "/signup") {
    const { email, password } = (await req.json().catch(() => ({}))) as Record<string, unknown>;
    if (!isStr(email) || !isStr(password)) return res({ error: "email and password are required" }, 400);

    const { data, error } = await supabase.auth.signUp({ email, password });
    if (error) return res({ error: error.message }, 400);

    return res({ userId: data.user?.id ?? null, session: data.session ?? null }, 201);
  }

  // POST /auth/login
  if (req.method === "POST" && path === "/login") {
    const { email, password } = (await req.json().catch(() => ({}))) as Record<string, unknown>;
    if (!isStr(email) || !isStr(password)) return res({ error: "email and password are required" }, 400);

    const { data, error } = await supabase.auth.signInWithPassword({ email, password });
    if (error) return res({ error: error.message }, 400);

    return res({ userId: data.user?.id ?? null, session: data.session }, 200);
  }

  return res({ error: "Not found" }, 404);
});
