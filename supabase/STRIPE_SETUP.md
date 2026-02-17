# Stripe Donation Setup - Complete steps


### Database Schema
**Migration**: `20260216160148_003_allow_anonymous_donations.sql`
- `userId` → nullable (for anonymous donations)
- New columns:
  - `donor_email` - Donor's email (optional)
  - `donor_name` - Donor's name (optional)
  - `stripe_payment_intent_id` - Unique Stripe payment ID

### Edge Functions
1. **create-checkout-session** - Creates Stripe checkout session
2. **stripe-oneTimeDonation-webhook** - Receives Stripe events and saves donations

---

## 🚀 Installation & Setup

### Step 1: Install Stripe CLI (Windows)

Download and install Stripe CLI:

```powershell
# Download Stripe CLI
$progressPreference = 'silentlyContinue'
Invoke-WebRequest -Uri "https://github.com/stripe/stripe-cli/releases/download/v1.21.8/stripe_1.21.8_windows_x86_64.zip" -OutFile "$env:TEMP\stripe-cli.zip"

# Unzip naar user directory
Expand-Archive -Path "$env:TEMP\stripe-cli.zip" -DestinationPath "$env:USERPROFILE\stripe-cli" -Force

# Test installation
cd $env:USERPROFILE\stripe-cli
.\stripe.exe --version
```

### Step 2: Stripe CLI Login

```powershell
cd $env:USERPROFILE\stripe-cli
.\stripe.exe login
```

This opens your browser for authentication. Follow the instructions.

### Step 3: Run Database Migration

```bash
cd c:\KDG_2025_26\radio-station-platform\supabase
npx supabase db reset
```

This runs all migrations and loads seed data.

### Step 4: Configure Environment Variables

Your Stripe keys are already in `.env.local`:
```
STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...
STRIPE_WEBHOOK_SECRET=whsec_... (from step 5)
```

### Step 5: Start Stripe Webhook Listener

**In a separate terminal (keep running):**

```powershell
cd $env:USERPROFILE\stripe-cli
.\stripe.exe listen --forward-to http://127.0.0.1:54321/functions/v1/stripe-oneTimeDonation-webhook
```

You'll see:
```
> Ready! Your webhook signing secret is whsec_xxxxx
```

**Copy this `whsec_xxxxx` value** and paste into `.env.local`:
```
STRIPE_WEBHOOK_SECRET=whsec_xxxxx
```

### Step 6: Start Supabase

```bash
cd c:\KDG_2025_26\radio-station-platform\supabase
npx supabase start
```

### Step 7: Start Edge Functions

**In a separate terminal (keep running):**

```bash
cd c:\KDG_2025_26\radio-station-platform\supabase
npx supabase functions serve --env-file c:\KDG_2025_26\radio-station-platform\supabase\.env.local --no-verify-jwt
```

⚠️ **Important**: `--no-verify-jwt` is required so Stripe webhooks (without auth header) can come through.

You'll see:
```
Serving functions on http://127.0.0.1:54321/functions/v1/<function-name>
 - http://127.0.0.1:54321/functions/v1/create-checkout-session
 - http://127.0.0.1:54321/functions/v1/stripe-oneTimeDonation-webhook
```

---

## 🧪 Testing

### Test 1: Create Checkout Session

```bash
curl -i --location --request POST 'http://127.0.0.1:54321/functions/v1/create-checkout-session' \
  --header 'Content-Type: application/json' \
  --data '{
    "amount": 10.00,
    "donorEmail": "test@example.com",
    "donorName": "Test Donor"
  }'
```

**Response:**
```json
{
  "sessionId": "cs_test_...",
  "url": "https://checkout.stripe.com/..."
}
```

### Test 2: Complete Payment

1. Open the `url` from the response in your browser
2. Fill in test card details:
   - **Card number**: `4242 4242 4242 4242`
   - **Expiry**: `12/34` (any future date)
   - **CVC**: `123`
3. Click **Pay**

### Test 3: Check Webhook Event

In the **Stripe listener terminal** you'll see:
```
--> checkout.session.completed [evt_xxx]
```

### Test 4: Check Donation in Database

**Via REST API:**

** See testPayment.http


---

## 🔧 How It Works

### Flow Diagram

```
┌─────────┐     POST /create-checkout-session      ┌──────────────┐
│ Visitor │ ────────────────────────────────────▶  │ Edge Function│
└─────────┘     { amount, email, name }            └──────────────┘
                                                           │
                                                           ▼
                                                    ┌─────────────┐
                                                    │   Stripe    │
                    Opens checkout URL              │  Checkout   │
┌─────────┐ ◀────────────────────────────────────  │  Session    │
│ Browser │                                         └─────────────┘
└─────────┘
     │
     │  Visitor vult betaling in
     │  (Card: 4242 4242 4242 4242)
     ▼
┌─────────────┐
│   Stripe    │  Payment successful!
│   Payment   │
└─────────────┘
     │
     │  checkout.session.completed event
     ▼
┌──────────────────┐        ┌───────────────┐         ┌──────────┐
│ Stripe Webhook   │ ─────▶ │ Edge Function │ ──────▶ │ Supabase │
│ (Stripe CLI)     │        │ stripe-webhook│         │ Database │
└──────────────────┘        └───────────────┘         └──────────┘
                                  │
                                  ▼
                           INSERT donation record
                           - userId: NULL
                           - amount: 10.00
                           - donor_email
                           - donor_name
                           - stripe_payment_intent_id
```

### Code Flow

#### 1. Create Checkout Session (`create-checkout-session/index.ts`)

```typescript
// Frontend calls with amount, email, name
const { amount, donorEmail, donorName } = await req.json();

// Create Stripe checkout session
const session = await stripe.checkout.sessions.create({
  payment_method_types: ["card", "bancontact", "ideal"],
  line_items: [{ price_data: {...}, quantity: 1 }],
  mode: "payment",
  metadata: { donorName, donorEmail }  // Saved in Stripe
});

// Return checkout URL
return { sessionId: session.id, url: session.url };
```

#### 2. Stripe Webhook Handler (`stripe-oneTimeDonation-webhook/index.ts`)

```typescript
// Validate webhook signature
const event = await stripe.webhooks.constructEventAsync(
  body, signature, webhookSecret
);

// Listen for successful payments
if (event.type === "checkout.session.completed") {
  const session = event.data.object;
  
  // Get payment intent for ID
  const paymentIntent = await stripe.paymentIntents.retrieve(
    session.payment_intent
  );
  
  // Save donation to database
  await supabaseClient.from("donations").insert({
    amount: session.amount_total / 100,  // Cents to euros
    donor_email: session.customer_email,
    donor_name: session.metadata?.donorName,
    stripe_payment_intent_id: paymentIntent.id,
    userId: null  // Anonymous!
  });
}
```

---

## 🎯 Important Details

### Why `constructEventAsync`?
Deno (Edge Runtime) requires async crypto operations:
```typescript
// ❌ WRONG - synchronous
const event = stripe.webhooks.constructEvent(...)

// ✅ CORRECT - asynchronous
const event = await stripe.webhooks.constructEventAsync(...)
```

### Why `--no-verify-jwt`?
Stripe webhooks do **not** send an Authorization header. Without this flag you'll get:
```
Error: Missing authorization header
```

### Webhook Secret is Session-Specific
The `whsec_xxx` key from `stripe listen` is **temporary** and valid while the listener is running. For production, use a permanent webhook secret from Stripe Dashboard.

---

## 🔐 Security Checklist

- ✅ Webhook signature verificatie (via `constructEventAsync`)
- ✅ Stripe keys in `.env.local` (niet in git)
- ✅ Payment intent ID opslaan (tegen duplicates)
- ✅ Amount validatie (minimum €1)
- ✅ Email format validatie in database

---

## 🐛 Troubleshooting

### "Missing authorization header"
**Problem**: Edge Functions expect auth header  
**Solution**: Start with `--no-verify-jwt` flag

### "SubtleCryptoProvider cannot be used in synchronous context"
**Problem**: Using `constructEvent` instead of `constructEventAsync`  
**Solution**: Use `await stripe.webhooks.constructEventAsync(...)`

### Webhook not arriving
**Check**:
1. Stripe listener is running (`stripe listen ...`)
2. Edge Functions are running (`npx supabase functions serve ...`)
3. Webhook URL correct: `http://127.0.0.1:54321/functions/v1/stripe-oneTimeDonation-webhook`
4. Webhook secret in `.env.local` is correct

### Donation not in database
**Check**:
1. Stripe listener terminal for errors
2. Edge Functions terminal for logs
3. Supabase Studio → Table Editor → donations

### Edge Function 404 after renaming
**Problem**: Renamed edge function folder but config.toml still references old name  
**Solution**: Update `config.toml`:
```toml
[functions.your-new-name]
enabled = true
verify_jwt = false
import_map = "./functions/your-new-name/deno.json"
entrypoint = "./functions/your-new-name/index.ts"
```
Then restart Edge Functions and update Stripe listener URL.

---



## ✅ Success Criteria

User story: **"As a visitor I want to be able to donate via Stripe without making an account"**

- ✅ Visitor can donate without logging in
- ✅ Multiple payment methods (Card, Bancontact, iDEAL)
- ✅ Donation is automatically saved
- ✅ Email and name are optional
- ✅ Secure via Stripe Checkout
- ✅ Webhook validation with signature

**Status**: ✨ COMPLETE ✨
