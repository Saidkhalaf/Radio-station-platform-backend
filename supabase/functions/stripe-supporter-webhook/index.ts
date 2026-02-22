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

  const { error } = await supabase
      .from("subscriptions")
      .upsert(payload, { onConflict: "stripe_subscription_id" });

  if (error) throw new Error(`Failed to upsert subscription: ${error.message}`);

  return supporter_status;
}

async function syncRole(args: {
  supabase: ReturnType<typeof createClient>;
  userId: string;
  supporter_status: SupporterStatus;
}) {
  const { supabase, userId, supporter_status } = args;

  // Keep SUPPORTER while ACTIVE (even if cancel_at_period_end=true)
  // Remove when PAST_DUE or CANCELED
  if (supporter_status === "ACTIVE") {
    const { error } = await supabase
        .from("user_roles")
        .upsert({ userId, role: "SUPPORTER" }, { onConflict: "userId,role" });

    if (error) throw new Error(`Failed to upsert SUPPORTER role: ${error.message}`);
    return;
  }

  const { error } = await supabase
      .from("user_roles")
      .delete()
      .eq("userId", userId)
      .eq("role", "SUPPORTER");

  if (error) throw new Error(`Failed to delete SUPPORTER role: ${error.message}`);
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const stripe = new Stripe(assertEnv("STRIPE_SECRET_KEY"), {
      apiVersion: "2023-10-16",
      httpClient: Stripe.createFetchHttpClient(),
    });

    const signature = getStripeSignature(req);
    if (!signature) {
      return new Response(JSON.stringify({ error: "Missing Stripe signature" }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const webhookSecret = assertEnv("STRIPE_WEBHOOK_SECRET");
    const rawBody = await req.text();

    const event = await stripe.webhooks.constructEventAsync(
        rawBody,
        signature,
        webhookSecret,
    );

    const supabase = createClient(assertEnv("SUPABASE_URL"), assertEnv("SUPABASE_SERVICE_ROLE_KEY"), {
      auth: { persistSession: false },
    });

    // subscription lifecycle events
    if (
        event.type === "customer.subscription.created" ||
        event.type === "customer.subscription.updated" ||
        event.type === "customer.subscription.deleted"
    ) {
      const sub = event.data.object as Stripe.Subscription;

      const userId =
          (sub.metadata?.userId as string | undefined) ||
          (sub.metadata?.userid as string | undefined) ||
          "";

      if (!userId) {
        console.warn(`Missing userId metadata on subscription ${sub.id}`);
        return new Response(JSON.stringify({ received: true, warning: "missing_userId_metadata" }), {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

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

      if (!subId) {
        return new Response(JSON.stringify({ received: true }), {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      const sub = await stripe.subscriptions.retrieve(subId);

      const userId =
          (sub.metadata?.userId as string | undefined) ||
          (sub.metadata?.userid as string | undefined) ||
          "";

      if (!userId) {
        console.warn(`Missing userId metadata on subscription ${sub.id} (invoice.payment_failed)`);
        return new Response(JSON.stringify({ received: true, warning: "missing_userId_metadata" }), {
          status: 200,
          headers: { ...corsHeaders, "Content-Type": "application/json" },
        });
      }

      const supporter_status = await upsertSubscription({ supabase, userId, sub });
      await syncRole({ supabase, userId, supporter_status });

      return new Response(JSON.stringify({ received: true }), {
        status: 200,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // ignore other events
    return new Response(JSON.stringify({ received: true }), {
      status: 200,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (error) {
    console.error("stripe-supporter-webhook error:", error);
    return new Response(JSON.stringify({ error: error.message }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
