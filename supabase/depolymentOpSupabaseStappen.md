##  Production Deployment

 **Important**: These steps are only needed for deployment to a live Supabase project.
### 0. Link to Remote Project (one-time)

If you don't have a Supabase project yet:
1. Go to https://supabase.com/dashboard
2. Create a new project
3. Wait until the project is ready

Link your local project:
```bash
cd c:\KDG_2025_26\radio-station-platform\supabase
npx supabase link --project-ref your-project-ref
```

Find your project ref in Supabase Dashboard → **Project Settings** → **General**.

### 1. Register Stripe Webhook Endpoint

In Stripe Dashboard:
1. Go to **Developers** → **Webhooks**
2. Click **Add endpoint**
3. URL: `https://your-project.supabase.co/functions/v1/stripe-oneTimeDonation-webhook`
4. Events: `checkout.session.completed`
5. Copy **Signing secret**

### 2. Environment Variables in Supabase

In Supabase Dashboard:
1. Go to **Edge Functions** → **Settings**
2. Add:
   ```
   STRIPE_SECRET_KEY=sk_live_...
   STRIPE_WEBHOOK_SECRET=whsec_... (from step 1)
   ```

### 3. Deploy Edge Functions

```bash
npx supabase functions deploy create-checkout-session
npx supabase functions deploy stripe-oneTimeDonation-webhook
```

### 4. Push Migrations to Production

```bash
npx supabase db push
```

This pushes all local migrations to your remote database.

---

## 🔄 Local vs Production

### Local Development
- **Database**: `npx supabase db reset` (restart with migrations)
- **Edge Functions**: `npx supabase functions serve --no-verify-jwt`
- **Webhooks**: Stripe CLI forwarding (`stripe listen`)
- **URL**: http://127.0.0.1:54321

### Production
- **Database**: `npx supabase db push` (push migrations)
- **Edge Functions**: `npx supabase functions deploy`
- **Webhooks**: Direct from Stripe to your function
- **URL**: https://your-project.supabase.co

---

## 🔧 Renaming Edge Functions

If you rename an edge function folder:

1. **Update config.toml**:
```toml
[functions.new-function-name]
enabled = true
verify_jwt = false
import_map = "./functions/new-function-name/deno.json"
entrypoint = "./functions/new-function-name/index.ts"
```

2. **Restart Edge Functions in case of change name of edge function**:
```bash
npx supabase functions serve --env-file path/to/.env.local --no-verify-jwt
```

3. **Update Stripe listener**:
```bash
stripe listen --forward-to http://127.0.0.1:54321/functions/v1/new-function-name
```

4. **For production**: Redeploy and update webhook URL in Stripe Dashboard

---