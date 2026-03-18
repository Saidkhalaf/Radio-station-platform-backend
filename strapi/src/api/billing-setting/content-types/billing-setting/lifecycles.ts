type BillingInterval = 'month' | 'year';

type BillingSettingData = {
    subscription_amount?: number | string;
    currency?: string;
    billing_interval?: BillingInterval;
    active_stripe_price_id?: string | null;
    isActive?: boolean;
    id?: number;
};

const BILLING_SETTING_UID = 'api::billing-setting.billing-setting';

function getStrapiInstance(): any {
    const app = (globalThis as any).strapi;
    if (!app) {
        throw new Error('Strapi instance is not initialized yet.');
    }

    return app;
}

function toComparableAmount(value: unknown): number | null {
    if (value === null || value === undefined) return null;

    const parsed = typeof value === 'number' ? value : Number.parseFloat(String(value));
    if (!Number.isFinite(parsed)) return null;

    return Number(parsed.toFixed(2));
}

function normalizeText(value: unknown): string {
    return String(value ?? '').trim().toLowerCase();
}

function normalizeOptionalId(value: unknown): string | null {
    const normalized = String(value ?? '').trim();
    return normalized ? normalized : null;
}

function hasPricingChange(previous: BillingSettingData, next: BillingSettingData): boolean {
    return (
        toComparableAmount(previous.subscription_amount) !== toComparableAmount(next.subscription_amount) ||
        normalizeText(previous.currency) !== normalizeText(next.currency) ||
        normalizeText(previous.billing_interval) !== normalizeText(next.billing_interval)
    );
}

function hasRequiredPricingFields(data: BillingSettingData): boolean {
    return Boolean(
        data.subscription_amount !== undefined &&
            data.subscription_amount !== null &&
            data.currency &&
            data.billing_interval
    );
}

async function resolveStripeProductId(): Promise<string | null> {
    const envProductId =
        normalizeOptionalId(process.env.SUPPORTER_PRODUCT_ID) ||
        normalizeOptionalId(process.env.STRIPE_PRODUCT_ID) ||
        normalizeOptionalId(process.env.BILLING_DEFAULT_STRIPE_PRODUCT_ID);

    return envProductId;
}

async function applyStripePriceRotation(event: any, previous?: BillingSettingData | null) {
    const app = getStrapiInstance();
    const incoming: BillingSettingData = event.params.data ?? {};
    const incomingActiveStripePriceId = normalizeOptionalId(incoming.active_stripe_price_id);
    const resolvedStripeProductId = await resolveStripeProductId();

    const merged: BillingSettingData = {
        ...(previous ?? {}),
        ...incoming,
        active_stripe_price_id: incomingActiveStripePriceId ?? normalizeOptionalId(previous?.active_stripe_price_id),
    };

    if (!hasRequiredPricingFields(merged)) {
        return;
    }

    if (!resolvedStripeProductId) {
        throw new Error(
            'Unable to create Stripe price: missing Stripe product id in env. Set SUPPORTER_PRODUCT_ID or STRIPE_PRODUCT_ID.'
        );
    }

    const isCreate = !previous;
    const pricingChanged = previous ? hasPricingChange(previous, merged) : true;
    const needsNewPrice = isCreate
        ? !merged.active_stripe_price_id
        : pricingChanged || !merged.active_stripe_price_id;

    if (!needsNewPrice) {
        return;
    }

    const billingSettingService = app.service(BILLING_SETTING_UID) as any;

    const newPriceId = await billingSettingService.createStripePriceForSetting({
        subscription_amount: merged.subscription_amount,
        currency: merged.currency,
        billing_interval: merged.billing_interval,
        stripe_product_id: resolvedStripeProductId,
    });

    event.params.data = {
        ...(event.params.data ?? {}),
        active_stripe_price_id: newPriceId,
    };

    const oldPriceId = normalizeOptionalId(previous?.active_stripe_price_id);
    if (oldPriceId && oldPriceId !== newPriceId) {
        try {
            await billingSettingService.deactivateStripePrice(oldPriceId);
        } catch (error: any) {
            app.log.warn(`Failed to deactivate old Stripe price ${oldPriceId}: ${error.message}`);
        }
    }
}

async function deactivateOtherActiveEntries(currentId: number): Promise<void> {
    const app = getStrapiInstance();

    const activeEntries = await app.db.query(BILLING_SETTING_UID).findMany({
        where: {
            id: { $ne: currentId },
            isActive: true,
        },
        select: ['id'],
    });

    for (const entry of activeEntries) {
        await app.entityService.update(BILLING_SETTING_UID, entry.id, {
            data: { isActive: false },
        });
    }
}

function setSupporterPriceEnv(priceId?: string | null): void {
    if (!priceId) {
        return;
    }

    process.env.SUPPORTER_PRICE_ID = priceId;
}

export default {
    async beforeCreate(event: any) {
        await applyStripePriceRotation(event);
    },

    async afterCreate(event: any) {
        const created = event?.result as BillingSettingData | undefined;
        const createdId = Number(created?.id);

        if (!Number.isFinite(createdId)) {
            return;
        }

        if (created?.isActive) {
            await deactivateOtherActiveEntries(createdId);
            setSupporterPriceEnv(created.active_stripe_price_id ?? null);
        }
    },

    async beforeUpdate(event: any) {
        const app = getStrapiInstance();
        const id = Number(event.params?.where?.id);
        if (!Number.isFinite(id)) {
            return;
        }

        const previous = await app.entityService.findOne(BILLING_SETTING_UID, id, {
            fields: [
                'id',
                'subscription_amount',
                'currency',
                'billing_interval',
                'active_stripe_price_id',
                'isActive',
            ],
        });

        await applyStripePriceRotation(event, (previous ?? null) as BillingSettingData | null);
    },

    async afterUpdate(event: any) {
        const updated = event?.result as BillingSettingData | undefined;
        const updatedId = Number(updated?.id);

        if (!Number.isFinite(updatedId)) {
            return;
        }

        if (updated?.isActive) {
            await deactivateOtherActiveEntries(updatedId);
            setSupporterPriceEnv(updated.active_stripe_price_id ?? null);
        }
    },
};
