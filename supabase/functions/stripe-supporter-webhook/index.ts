// supabase/functions/stripe-supporter-webhook/index.ts
import Stripe from "https://esm.sh/stripe@14.10.0?target=deno";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.3";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
      "authorization, x-client-info, apikey, content-type, stripe-signature",
};

type SupporterStatus = "ACTIVE" | "PAST_DUE" | "CANCELED";

function mapStripeStatusToSupporterStatus(stripeStatus: string): SupporterStatus {
  switch (stripeStatus) {
    case "active":
    case "trialing":
      return "ACTIVE";
    case "past_due":
    case "unpaid":
    case "incomplete":
    case "incomplete_expired":
      return "PAST_DUE";
    case "canceled":
      return "CANCELED";
    default:
      return "PAST_DUE";
  }
}

function toIsoFromUnixSeconds(sec?: number | null): string | null {
  if (!sec) return null;
  return new Date(sec * 1000).toISOString();
}

function getStripeSignature(req: Request): string | null {
  return req.headers.get("stripe-signature") || req.headers.get("Stripe-Signature");
}

function assertEnv(name: string): string {
  const v = Deno.env.get(name);
  if (!v) throw new Error(`Missing env var: ${name}`);
  return v;
}

function extractCustomerId(sub: Stripe.Subscription): string | null {
  if (!sub.customer) return null;
  if (typeof sub.customer === "string") return sub.customer;
  return sub.customer.id ?? null;
}

function computePrice(sub: Stripe.Subscription): number {
  const firstItem = sub.items?.data?.[0];
  const unitAmount = firstItem?.price?.unit_amount ?? 0; // cents
  return unitAmount / 100;
}

async function upsertSubscription(args: {
  supabase: ReturnType<typeof createClient>;
  userId: string;
  sub: Stripe.Subscription;
}) {
  const { supabase, userId, sub } = args;

  const supporter_status = mapStripeStatusToSupporterStatus(sub.status ?? "unknown");

  const payload = {
    userId,
    stripe_subscription_id: sub.id,
    stripe_customer_id: extractCustomerId(sub),
    supporter_status,
    cancel_at_period_end: Boolean(sub.cancel_at_period_end),
    period_start: toIsoFromUnixSeconds(sub.current_period_start),
    period_end: toIsoFromUnixSeconds(sub.current_period_end),
    price: computePrice(sub),
  };

  console.log("[webhook] upsert subscriptions payload:", {
    userId,
    stripe_subscription_id: payload.stripe_subscription_id,
    stripe_customer_id: payload.stripe_customer_id,
    supporter_status: payload.supporter_status,
    cancel_at_period_end: payload.cancel_at_period_end,
    period_start: payload.period_start,
    period_end: payload.period_end,
    price: payload.price,
  });

  const { data, error } = await supabase
      .from("subscriptions")
      .upsert(payload, { onConflict: "stripe_subscription_id" })
      .select();

  if (error) throw new Error(`Failed to upsert subscription: ${error.message}`);

  console.log("[webhook] upsert subscriptions OK rows:", data?.length ?? 0);

  return supporter_status;
}

async function syncRole(args: {
  supabase: ReturnType<typeof createClient>;
  userId: string;
  supporter_status: SupporterStatus;
}) {
  const { supabase, userId, supporter_status } = args;

  console.log("[webhook] sync role:", { userId, supporter_status });

  // Keep SUPPORTER while ACTIVE (even if cancel_at_period_end=true)
  // Remove when PAST_DUE or CANCELED
  if (supporter_status === "ACTIVE") {
    const { data, error } = await supabase
        .from("user_roles")
        .upsert({ userId, role: "SUPPORTER" }, { onConflict: "userId,role" })
        .select();

    if (error) throw new Error(`Failed to upsert SUPPORTER role: ${error.message}`);

    console.log("[webhook] SUPPORTER role upsert OK rows:", data?.length ?? 0);
    return;
  }

  const { error } = await supabase
      .from("user_roles")
      .delete()
      .eq("userId", userId)
      .eq("role", "SUPPORTER");

  if (error) throw new Error(`Failed to delete SUPPORTER role: ${error.message}`);

  console.log("[webhook] SUPPORTER role deleted OK");
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  // Minimal request tracing
  console.log("[webhook] incoming request", {
    method: req.method,
    hasStripeSignature: Boolean(getStripeSignature(req)),
    url: req.url,
  });

  try {
    // Env sanity checks (do not print secrets)
    const stripeSecretKey = assertEnv("STRIPE_SECRET_KEY");
    const webhookSecret = assertEnv("STRIPE_WEBHOOK_SECRET");
    const supabaseUrl = assertEnv("SUPABASE_URL");
    const supabaseServiceRole = assertEnv("SUPABASE_SERVICE_ROLE_KEY");

    console.log("[webhook] env ok:", {
      hasStripeSecretKey: Boolean(stripeSecretKey),
      hasWebhookSecret: Boolean(webhookSecret),
      supabaseUrl,
      hasServiceRoleKey: Boolean(supabaseServiceRole),
    });

    const stripe = new Stripe(stripeSecretKey, {
      apiVersion: "2023-10-16",
      httpClient: Stripe.createFetchHttpClient(),
    });

    const signature = getStripeSignature(req);
    if (!signature) {
      console.warn("[webhook] missing stripe-signature header");
      return new Response(JSON.stringify({ error: "Missing Stripe signature" }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const rawBody = await req.text();
    console.log("[webhook] raw body length:", rawBody.length);

    let event: Stripe.Event;
    try {
      event = await stripe.webhooks.constructEventAsync(rawBody, signature, webhookSecret);
    } catch (e) {
      console.error("[webhook] signature verification failed:", e?.message ?? e);
      return new Response(JSON.stringify({ error: "Invalid signature", details: e?.message ?? String(e) }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    console.log("[webhook] event received:", {
      type: event.type,
      id: event.id,
      created: event.created,
    });

    const supabase = createClient(supabaseUrl, supabaseServiceRole, {
      auth: { persistSession: false },
    });

    // subscription lifecycle events
    if (
        event.type === "customer.subscription.created" ||
        event.type === "customer.subscription.updated" ||
        event.type === "customer.subscription.deleted"
    ) {
      const sub = event.data.object as Stripe.Subscription;

      console.log("[webhook] subscription event:", {
        stripe_subscription_id: sub.id,
        stripe_status: sub.status,
        cancel_at_period_end: sub.cancel_at_period_end,
        current_period_end: sub.current_period_end,
        metadata_keys: Object.keys(sub.metadata ?? {}),
      });

      const userId =
          (sub.metadata?.userId as string | undefined) ||
          (sub.metadata?.userid as string | undefined) ||
          "";

      if (!userId) {
        console.warn("[webhook] Missing userId metadata on subscription", {
          stripe_subscription_id: sub.id,
          metadata: sub.metadata,
        });

        return new Response(
            JSON.stringify({ received: true, warning: "missing_userId_metadata" }),
            { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } },
        );
      }

      console.log("[webhook] resolved userId from metadata:", userId);

      const supporter_status = await upsertSubscription({ supabase, userId, sub });
      await syncRole({ supabase, userId, supporter_status });

      return new Response(JSON.stringify({ received: true }), {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // payment failure -> retrieve subscription then process it
    if (event.type === "invoice.payment_failed") {
      const invoice = event.data.object as Stripe.Invoice;

      const subId =
          typeof invoice.subscription === "string"
              ? invoice.subscription
              : invoice.subscription?.id ?? null;

      console.log("[webhook] invoice.payment_failed:", {
        invoice_id: invoice.id,
        subscription_id: subId,
      });

      if (!subId) {
        console.warn("[webhook] invoice.payment_failed without subscription id");
        return new Response(JSON.stringify({ received: true }), {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      const sub = await stripe.subscriptions.retrieve(subId);

      console.log("[webhook] retrieved subscription after payment_failed:", {
        stripe_subscription_id: sub.id,
        stripe_status: sub.status,
        metadata_keys: Object.keys(sub.metadata ?? {}),
      });

      const userId =
          (sub.metadata?.userId as string | undefined) ||
          (sub.metadata?.userid as string | undefined) ||
          "";

      if (!userId) {
        console.warn("[webhook] Missing userId metadata on subscription (invoice.payment_failed)", {
          stripe_subscription_id: sub.id,
          metadata: sub.metadata,
        });

        return new Response(
            JSON.stringify({ received: true, warning: "missing_userId_metadata" }),
            { status: 200, headers: { ...corsHeaders, "Content-Type": "application/json" } },
        );
      }

      console.log("[webhook] resolved userId from metadata:", userId);

      const supporter_status = await upsertSubscription({ supabase, userId, sub });
      await syncRole({ supabase, userId, supporter_status });

      return new Response(JSON.stringify({ received: true }), {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    console.log("[webhook] event ignored:", event.type);

    return new Response(JSON.stringify({ received: true }), {
      status: 200,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    console.error("[webhook] unhandled error:", error?.message ?? error, error);
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
