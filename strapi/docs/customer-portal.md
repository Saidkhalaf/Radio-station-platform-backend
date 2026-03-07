# Stripe Customer Portal - User Story Implementation

## User Story
**As a supporter**, I want to access the Stripe customer portal so that I can manage my payments.

## Overview
This feature allows authenticated supporters (users with active subscriptions) to access Stripe's hosted customer portal where they can:
- View and update payment methods
- Update billing information
- View invoice history
- Cancel or modify subscriptions
- Download receipts

## Implementation Details

### 1. Service Method
**File:** `src/api/billing/services/billing.ts`

The `createCustomerPortalSession` method:
- Validates the user has an active subscription
- Retrieves the user's Stripe customer ID from their subscription
- Creates a Stripe billing portal session
- Returns the portal URL for redirection

### 2. Controller
**File:** `src/api/billing/controllers/billing.ts`

The `getCustomerPortalSession` controller:
- Authenticates the user via JWT token
- Calls the service method to create the portal session
- Returns the portal URL to the frontend

### 3. Route
**File:** `src/api/billing/routes/customer_portal.ts`

**Endpoint:** `POST /api/billing/customer-portal`
**Authentication:** Required (JWT Bearer token)

### 4. Environment Variables
**File:** `.env`

Added `FRONTEND_ORIGIN` for configuring the return URL after users exit the customer portal.

## API Usage

### Request
```http
POST /api/billing/customer-portal
Authorization: Bearer <JWT_TOKEN>
Origin: http://localhost:3000
```

### Success Response (200 OK)
```json
{
  "success": true,
  "url": "https://billing.stripe.com/session/xxx..."
}
```

### Error Responses

**No Subscription (400 Bad Request)**
```json
{
  "message": "No active subscription or Stripe customer found. You need to be a supporter to access the customer portal."
}
```

**Unauthorized (401)**
```json
{
  "message": "No authorization token provided"
}
```

**User Not Found (401)**
```json
{
  "message": "User not found"
}
```

## Frontend Integration

### Example React Implementation
```javascript
const handleOpenCustomerPortal = async () => {
  try {
    const response = await fetch('http://localhost:1337/api/billing/customer-portal', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${userJwtToken}`,
        'Origin': window.location.origin,
      },
    });

    const data = await response.json();

    if (data.success && data.url) {
      // Redirect to Stripe customer portal
      window.location.href = data.url;
    } else {
      console.error('Failed to create portal session:', data.message);
    }
  } catch (error) {
    console.error('Error accessing customer portal:', error);
  }
};
```

### Example Button Component
```jsx
<button 
  onClick={handleOpenCustomerPortal}
  className="btn-manage-subscription"
>
  Manage Payment & Subscription
</button>
```

## Testing

### Manual Testing with HTTP Client
See `tests/test-api.http` - Step 6 for testing the customer portal endpoint.

### Test Scenario
1. Authenticate as a supporter user
2. Call the customer portal endpoint with the JWT token
3. Verify the response contains a valid Stripe portal URL
4. Test the URL redirects to Stripe's hosted portal
5. Verify the return URL brings users back to your app

## Stripe Dashboard Configuration

### Before using this feature, ensure:
1. **Stripe Customer Portal is enabled** in your Stripe Dashboard
2. Navigate to: Settings → Billing → Customer portal
3. Configure:
   - Allowed features (payment methods, invoices, subscription cancellation)
   - Branding (colors, logo)
   - Business information
   - Terms and privacy links

### Important Notes
- The customer portal session URL expires after a short time
- Users are redirected back to `FRONTEND_ORIGIN/supporter/portal` after management
- All changes made in the portal trigger Stripe webhooks for syncing with Strapi

## Security Considerations
- JWT authentication ensures only authenticated users can access
- Only users with active subscriptions can create portal sessions
- Stripe customer ID is validated before session creation
- All payment processing happens on Stripe's secure servers

## User Flow
1. User logs in to your application
2. User navigates to "Manage Subscription" or similar
3. Frontend calls `/api/billing/customer-portal` with JWT
4. Backend creates a Stripe portal session
5. User is redirected to Stripe's hosted portal
6. User manages their subscription/payment methods
7. User clicks "Return to [Your App]" in portal
8. User is redirected back to `FRONTEND_ORIGIN/supporter/portal`

## Related Endpoints
- `POST /api/billing/subscription/checkout-session` - Create new subscription
- `POST /api/billing/subscription/cancel` - Cancel subscription programmatically
- `POST /api/billing/donation/checkout-session` - Create donation session
- `POST /api/billing/stripe/webhook` - Handle Stripe webhook events

## Dependencies
- `stripe` npm package (v20.4.0)
- Strapi users-permissions plugin
- Active Stripe account with customer portal enabled

## Future Enhancements
- Add audit logging for portal access
- Email notifications when payment methods are updated
- Custom portal configuration per user role
- Analytics tracking for portal usage
