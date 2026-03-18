/**
 * billing-setting service
 */

import { factories } from '@strapi/strapi';
import type Stripe from 'stripe';

const BILLING_SETTING_UID = 'api::billing-setting.billing-setting';

type BillingInterval = 'month' | 'year';

type BillingSettingRecord = {
	id: number;
	subscription_amount: number | string;
	currency: string;
	billing_interval: BillingInterval;
	active_stripe_price_id?: string | null;
	isActive?: boolean;
};

function getStripe(): Stripe {
	const StripeLib = require('stripe');
	const key = process.env.STRIPE_SECRET_KEY;
	if (!key) throw new Error('Missing STRIPE_SECRET_KEY');

	return new StripeLib(key, {
		apiVersion: '2026-02-25.clover',
	});
}

function toMinorUnits(amount: number | string): number {
	const parsed = typeof amount === 'number' ? amount : Number.parseFloat(String(amount));
	if (!Number.isFinite(parsed) || parsed <= 0) {
		throw new Error('Billing setting subscription_amount must be a positive number');
	}

	return Math.round(parsed * 100);
}

function normalizeCurrency(currency: string): string {
	const normalized = String(currency || '').trim().toLowerCase();
	if (!normalized) {
		throw new Error('Billing setting currency is required');
	}

	return normalized;
}

function normalizeOptionalId(value: unknown): string | null {
	const normalized = String(value ?? '').trim();
	return normalized ? normalized : null;
}

function resolveStripeProductIdFromEnv(): string | null {
	return (
		normalizeOptionalId(process.env.SUPPORTER_PRODUCT_ID) ||
		normalizeOptionalId(process.env.STRIPE_PRODUCT_ID) ||
		normalizeOptionalId(process.env.BILLING_DEFAULT_STRIPE_PRODUCT_ID)
	);
}

async function isStripePriceActive(priceId: string): Promise<boolean> {
	try {
		const stripe = getStripe();
		const price = await stripe.prices.retrieve(priceId);
		return Boolean(price?.active);
	} catch (error: any) {
		// If Stripe can't find/retrieve the price, treat it as unusable and rotate.
		return false;
	}
}

export default factories.createCoreService(BILLING_SETTING_UID, ({ strapi }) => ({
	async getLatestBillingSetting(): Promise<BillingSettingRecord | null> {
		const activeSetting = await strapi.db.query(BILLING_SETTING_UID).findOne({
			where: { isActive: true },
			orderBy: { updatedAt: 'desc' },
		});

		if (activeSetting) {
			return activeSetting as BillingSettingRecord;
		}

		const setting = await strapi.db.query(BILLING_SETTING_UID).findOne({
			orderBy: { updatedAt: 'desc' },
		});

		return (setting as BillingSettingRecord | null) ?? null;
	},

	async getBillingSettingById(id: number | string): Promise<BillingSettingRecord | null> {
		const numericId = Number(id);
		if (!Number.isFinite(numericId)) {
			return null;
		}

		const setting = await strapi.entityService.findOne(BILLING_SETTING_UID, numericId, {
			fields: [
				'subscription_amount',
				'currency',
				'billing_interval',
				'active_stripe_price_id',
			],
		});

		return (setting as unknown as BillingSettingRecord | null) ?? null;
	},

	async createStripePriceForSetting(args: {
		subscription_amount: number | string;
		currency: string;
		billing_interval: BillingInterval;
		stripe_product_id?: string | null;
	}): Promise<string> {
		const stripeProductId = normalizeOptionalId(args.stripe_product_id);
		if (!stripeProductId) {
			throw new Error('Missing Stripe product id. Set SUPPORTER_PRODUCT_ID or STRIPE_PRODUCT_ID in env.');
		}

		const stripe = getStripe();
		const price = await stripe.prices.create({
			product: stripeProductId,
			unit_amount: toMinorUnits(args.subscription_amount),
			currency: normalizeCurrency(args.currency),
			recurring: {
				interval: args.billing_interval,
			},
		});

		return price.id;
	},

	async deactivateStripePrice(priceId: string): Promise<void> {
		if (!priceId) return;

		const stripe = getStripe();
		await stripe.prices.update(priceId, { active: false });
	},

	async ensureActiveStripePriceId(settingId: number | string): Promise<string> {
		const setting = await (strapi.service(BILLING_SETTING_UID) as any).getBillingSettingById(settingId);
		if (!setting) {
			throw new Error(`Billing setting not found for id ${settingId}`);
		}

		const existingPriceId = normalizeOptionalId(setting.active_stripe_price_id);
		if (existingPriceId && (await isStripePriceActive(existingPriceId))) {
			return existingPriceId;
		}

		const createdPriceId = await (strapi.service(BILLING_SETTING_UID) as any).createStripePriceForSetting({
			subscription_amount: setting.subscription_amount,
			currency: setting.currency,
			billing_interval: setting.billing_interval,
			stripe_product_id: resolveStripeProductIdFromEnv(),
		});

		await strapi.entityService.update(BILLING_SETTING_UID, setting.id, {
			data: {
				active_stripe_price_id: createdPriceId,
			},
		});

		process.env.SUPPORTER_PRICE_ID = createdPriceId;

		return createdPriceId;
	},

	async getOrCreateActiveStripePriceId(): Promise<string> {
		const latest = await (strapi.service(BILLING_SETTING_UID) as any).getLatestBillingSetting();

		if (!latest) {
			throw new Error('No billing setting found. Create one in Strapi Admin first.');
		}

		const latestPriceId = normalizeOptionalId(latest.active_stripe_price_id);
		if (latestPriceId && (await isStripePriceActive(latestPriceId))) {
			return latestPriceId;
		}

		return (strapi.service(BILLING_SETTING_UID) as any).ensureActiveStripePriceId(latest.id);
	},
}));
