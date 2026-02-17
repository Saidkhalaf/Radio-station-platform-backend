import Stripe from "https://esm.sh/stripe@14.10.0?target=deno";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.3";

const stripe = new Stripe(Deno.env.get("STRIPE_SECRET_KEY") || "", {
  apiVersion: "2023-10-16",
  httpClient: Stripe.createFetchHttpClient(),
});

Deno.serve(async (req) => {
  const signature = req.headers.get("stripe-signature");
  const webhookSecret = Deno.env.get("STRIPE_WEBHOOK_SECRET");

  if (!signature || !webhookSecret) {
    return new Response(
      JSON.stringify({ error: "Missing signature or webhook secret" }),
      { status: 400 }
    );
  }

  try {
    const body = await req.text();
    const event = await stripe.webhooks.constructEventAsync(body, signature, webhookSecret);

    console.log("Webhook event received:", event.type);

    // Handle successful payment
    if (event.type === "checkout.session.completed") {
      const session = event.data.object as Stripe.Checkout.Session;

      // Initialize Supabase client
      const supabaseClient = createClient(
        Deno.env.get("SUPABASE_URL") || "",
        Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") || ""
      );

      // Get payment intent details
      const paymentIntent = await stripe.paymentIntents.retrieve(
        session.payment_intent as string
      );

      // Insert donation into database
      const { data, error } = await supabaseClient
        .from("donations")
        .insert({
          amount: (session.amount_total || 0) / 100, // Convert from cents
          donor_email: session.customer_email || session.metadata?.donorEmail,
          donor_name: session.metadata?.donorName || "Anonymous",
          stripe_payment_intent_id: paymentIntent.id,
          processed_at: new Date().toISOString(),
        })
        .select()
        .single();

      if (error) {
        console.error("Error inserting donation:", error);
        return new Response(
          JSON.stringify({ error: "Failed to save donation" }),
          { status: 500 }
        );
      }

      console.log("Donation saved successfully:", data);
    }

    return new Response(JSON.stringify({ received: true }), { status: 200 });

  } catch (error) {
    console.error("Webhook error:", error);
    return new Response(
      JSON.stringify({ error: error.message }),
      { status: 400 }
    );
  }
});
