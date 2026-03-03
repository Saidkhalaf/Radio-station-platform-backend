// scripts/seed.js
// Run: node scripts/seed.js

'use strict';

const { createStrapi } = require('@strapi/strapi');

const nowIso = () => new Date().toISOString();
const daysFromNowIso = (days) => new Date(Date.now() + days * 24 * 60 * 60 * 1000).toISOString();
const daysAgoIso = (days) => new Date(Date.now() - days * 24 * 60 * 60 * 1000).toISOString();

const pick = (arr) => arr[Math.floor(Math.random() * arr.length)];
const randint = (min, max) => Math.floor(Math.random() * (max - min + 1)) + min;
const slugish = (s) =>
    String(s)
        .trim()
        .toLowerCase()
        .replace(/[^a-z0-9]+/g, '_')
        .replace(/^_+|_+$/g, '');

async function main() {
    const strapi = await createStrapi();
    await strapi.load();

    const SEED_RESET = String(process.env.SEED_RESET || '').toLowerCase() === 'true';

    const log = (...args) => console.log('[seed]', ...args);

    const uid = async (modelUid, field, base) => {
        // ensure UID uniqueness by adding a small random suffix
        const suffix = Math.random().toString(36).slice(2, 8);
        const value = `${base}_${suffix}`;
        return value;
    };

    const findOneBy = async (modelUid, filters) => {
        const rows = await strapi.entityService.findMany(modelUid, {
            filters,
            limit: 1,
            publicationState: 'preview',
        });
        return rows?.[0] ?? null;
    };

    const ensure = async (modelUid, filters, data) => {
        const existing = await findOneBy(modelUid, filters);
        if (existing) return existing;
        return await strapi.entityService.create(modelUid, { data });
    };

    const ensurePublished = async (modelUid, filters, data) => {
        const existing = await findOneBy(modelUid, filters);
        if (existing) return existing;

        return await strapi.entityService.create(modelUid, {
            data: {
                ...data,
                publishedAt: nowIso(),
            },
        });
    };

    const resetCollection = async (modelUid) => {
        const rows = await strapi.entityService.findMany(modelUid, {
            limit: 1000,
            publicationState: 'preview',
        });
        for (const r of rows) {
            await strapi.entityService.delete(modelUid, r.id);
        }
    };

    const resetPluginUsers = async () => {
        const rows = await strapi.entityService.findMany('plugin::users-permissions.user', { limit: 1000 });
        for (const r of rows) {
            await strapi.entityService.delete('plugin::users-permissions.user', r.id);
        }
    };

    if (SEED_RESET) {
        log('RESET enabled: clearing seeded tables...');
        // Order matters due to relations
        await resetCollection('api::tracklist-item.tracklist-item');
        await resetCollection('api::track.track');
        await resetCollection('api::episode.episode');
        await resetCollection('api::show.show');
        await resetCollection('api::tag.tag');
        await resetCollection('api::donation.donation');
        await resetCollection('api::subscription.subscription');
        await resetCollection('api::show-tag.show-tag'); // empty schema but safe
        await resetPluginUsers();
        log('RESET done.');
    }

    // ----- USERS -----
    const roleAuth = await strapi.query('plugin::users-permissions.role').findOne({ where: { type: 'authenticated' } });

    const users = [];
    const userSeeds = [
        { username: 'Omar', email: 'omar@example.com' },
        { username: 'Sara', email: 'sara@example.com' },
        { username: 'Yusuf', email: 'yusuf@example.com' },
        { username: 'Lina', email: 'lina@example.com' },
        { username: 'Noah', email: 'noah@example.com' },
    ];

    for (const u of userSeeds) {
        const user = await ensure(
            'plugin::users-permissions.user',
            { email: { $eq: u.email } },
            {
                username: u.username,
                email: u.email,
                confirmed: true,
                blocked: false,
                provider: 'local',
                // NOTE: this is fine for dev/demo. For production, create users through auth endpoints.
                password: 'Passw0rd!demo',
                role: roleAuth?.id,
            }
        );
        users.push(user);
    }

    // ----- TAGS -----
    const tagNames = [
        'Deep House',
        'Techno',
        'Lo-fi Beats',
        'Ambient',
        'Synthwave',
        'Indie Pop',
        'Hip-Hop',
        'Jazz Fusion',
        'Drum & Bass',
        'Chillout',
    ];

    const tags = [];
    for (const name of tagNames) {
        const t = await ensurePublished('api::tag.tag', { name: { $eq: name } }, { name });
        tags.push(t);
    }

    // ----- SHOWS (with episodes, tracks, tracklist items) -----
    const showBlueprints = [
        {
            Title: 'Midnight Frequency',
            Description:
                'A late-night mix series that floats between deep house, warm techno, and dreamy synth textures. Perfect for coding sessions and city-night drives.',
            Start: daysAgoIso(60),
            Ends: null,
            tagPool: ['Deep House', 'Techno', 'Synthwave', 'Chillout', 'Ambient'],
        },
        {
            Title: 'Coffee & Commits',
            Description:
                'Short episodes built for productivity: lo-fi grooves, soft percussion, and a steady BPM that keeps your focus locked.',
            Start: daysAgoIso(30),
            Ends: null,
            tagPool: ['Lo-fi Beats', 'Chillout', 'Indie Pop', 'Hip-Hop'],
        },
        {
            Title: 'Neon Arcade Sessions',
            Description:
                'Retro-futuristic energy: synthwave leads, punchy basslines, and nostalgia hits—like loading a classic game with modern sound design.',
            Start: daysAgoIso(90),
            Ends: null,
            tagPool: ['Synthwave', 'Drum & Bass', 'Techno', 'Indie Pop'],
        },
    ];

    const songPool = [
        { Title: 'Afterglow Circuit', Artist: 'Kairo', Album: 'Neon Hours', Source: 'Spotify' },
        { Title: 'Warm Static', Artist: 'Mira Lines', Album: 'Soft Signals', Source: 'YouTube' },
        { Title: 'Late Train Home', Artist: 'Juniper & Co.', Album: 'Midnight Notes', Source: 'Apple Music' },
        { Title: 'Pixel Drift', Artist: 'Arcade Drive', Album: '8-Bit Skyline', Source: 'Bandcamp' },
        { Title: 'Low Tide', Artist: 'Sable Sun', Album: 'Coastline', Source: 'SoundCloud' },
        { Title: 'Caffeine Loop', Artist: 'Commit Crew', Album: 'Build Passing', Source: 'Spotify' },
        { Title: 'Glass Skyline', Artist: 'Nova Habit', Album: 'City Lights', Source: 'YouTube' },
        { Title: 'Rain on Keycaps', Artist: 'LoFi Lantern', Album: 'Desk Dreams', Source: 'Spotify' },
        { Title: 'Magnetic Night', Artist: 'Orion Pulse', Album: 'Aurora', Source: 'Apple Music' },
        { Title: 'Subway Reverb', Artist: 'Grey Platform', Album: 'Underground', Source: 'SoundCloud' },
        { Title: 'Soft Compile', Artist: 'Binary Bloom', Album: 'Green Checks', Source: 'Bandcamp' },
        { Title: 'Neon Runner', Artist: 'VHS Vision', Album: 'Retrograde', Source: 'Spotify' },
    ];

    const shows = [];

    for (const sb of showBlueprints) {
        const showTagIds = tags
            .filter((t) => sb.tagPool.includes(t.name))
            .slice(0, randint(3, Math.min(5, sb.tagPool.length)))
            .map((t) => t.id);

        const show = await ensurePublished(
            'api::show.show',
            { Title: { $eq: sb.Title } },
            {
                Title: sb.Title,
                Description: sb.Description,
                Start: sb.Start,
                Ends: sb.Ends,
                tags: showTagIds,
            }
        );

        // episodes: 4 each
        const episodes = [];
        for (let i = 1; i <= 4; i++) {
            const epTitle = `${sb.Title} — Episode ${i}`;
            const episode = await ensurePublished(
                'api::episode.episode',
                { Title: { $eq: epTitle }, showId: { id: { $eq: show.id } } },
                {
                    Title: epTitle,
                    showId: show.id,
                }
            );
            episodes.push(episode);

            // track (1:1 with episode)
            const trackTitle = `Track for ${epTitle}`;
            const track = await ensurePublished(
                'api::track.track',
                { Title: { $eq: trackTitle }, episode_id: { id: { $eq: episode.id } } },
                {
                    Title: trackTitle,
                    episode_id: episode.id,
                }
            );

            // tracklist items: 8–12 items
            const itemCount = randint(8, 12);
            const startTime = new Date(Date.now() - randint(1, 20) * 24 * 60 * 60 * 1000);
            let cursor = startTime.getTime();

            for (let order = 1; order <= itemCount; order++) {
                const song = pick(songPool);
                const playSeconds = randint(120, 420); // 2–7 minutes
                const started = new Date(cursor);
                const stopped = new Date(cursor + playSeconds * 1000);
                cursor = stopped.getTime() + randint(3, 18) * 1000; // small gap

                await ensurePublished(
                    'api::tracklist-item.tracklist-item',
                    {
                        Order: { $eq: order },
                        Title: { $eq: song.Title },
                        Artist: { $eq: song.Artist },
                        track_id: { id: { $eq: track.id } },
                    },
                    {
                        Order: order,
                        Title: song.Title,
                        Artist: song.Artist,
                        Album: song.Album,
                        Player: randint(1, 3),
                        Source: song.Source,
                        Started: started.toISOString(),
                        Stopped: stopped.toISOString(),
                        PlayTime: playSeconds,
                        track_id: track.id,
                    }
                );
            }
        }

        // Unidirectional show.tracks (oneToMany without mappedBy): set on show after creating tracks.
        // Collect tracks for show by finding tracks whose episode belongs to show.
        const showEpisodeIds = episodes.map((e) => e.id);
        const showTracks = await strapi.entityService.findMany('api::track.track', {
            filters: { episode_id: { id: { $in: showEpisodeIds } } },
            limit: 1000,
            publicationState: 'preview',
        });

        await strapi.entityService.update('api::show.show', show.id, {
            data: {
                tracks: showTracks.map((t) => t.id),
                publishedAt: show.publishedAt || nowIso(),
            },
        });

        shows.push(show);
    }

    // ----- SUBSCRIPTIONS (1:1 with users) -----
    const statuses = ['ACTIVE', 'PAST_DUE', 'CANCELED'];
    const prices = [5, 10, 15, 25];

    for (const u of users.slice(0, 4)) {
        const status = pick(statuses);
        const price = pick(prices);
        const start = daysAgoIso(randint(5, 60));
        const end = daysFromNowIso(randint(5, 60));

        const stripeSubId = await uid('api::subscription.subscription', 'stripe_subscription_id', `sub_${slugish(u.username)}`);
        const stripeCustId = await uid('api::subscription.subscription', 'stripe_customer_id', `cus_${slugish(u.username)}`);

        await ensure(
            'api::subscription.subscription',
            { user_id: { id: { $eq: u.id } } },
            {
                user_id: u.id,
                supporter_status: status,
                price,
                period_start: start,
                period_end: end,
                stripe_subscription_id: stripeSubId,
                stripe_customer_id: stripeCustId,
                cancel_at_period_end: status === 'CANCELED' ? true : false,
            }
        );
    }

    // ----- DONATIONS -----
    const donorNames = [
        'Omar Al-Khateeb',
        'Sara Mahmoud',
        'Yusuf Ali',
        'Lina Hassan',
        'Noah Carter',
        'Maya Chen',
        'Amir Rahman',
        'Zoe Patel',
    ];

    const donationAmounts = [5, 10, 15, 20, 25, 50, 75, 100];

    // a few linked to users
    for (const u of users.slice(0, 3)) {
        for (let i = 0; i < 3; i++) {
            const amt = pick(donationAmounts);
            const processed = daysAgoIso(randint(1, 45));
            const donorName = pick(donorNames);
            const donorEmail = u.email;

            const intent = await uid('api::donation.donation', 'stripe_payment_intent_id', `pi_${slugish(u.username)}_${amt}`);

            await ensure(
                'api::donation.donation',
                { stripe_payment_intent_id: { $eq: intent } },
                {
                    userId: u.id,
                    amount: amt,
                    processed_at: processed,
                    donor_email: donorEmail,
                    donor_name: donorName,
                    stripe_payment_intent_id: intent,
                }
            );
        }
    }

    // plus some anonymous-style (no userId)
    for (let i = 0; i < 8; i++) {
        const amt = pick(donationAmounts);
        const processed = daysAgoIso(randint(1, 90));
        const donorName = pick(donorNames);
        const donorEmail = `${slugish(donorName)}${randint(10, 99)}@example.com`;
        const intent = await uid('api::donation.donation', 'stripe_payment_intent_id', `pi_guest_${amt}`);

        await ensure(
            'api::donation.donation',
            { stripe_payment_intent_id: { $eq: intent } },
            {
                amount: amt,
                processed_at: processed,
                donor_email: donorEmail,
                donor_name: donorName,
                stripe_payment_intent_id: intent,
            }
        );
    }

    // ----- SHOW-TAG (empty schema) -----
    // Keep a small number so it appears in API if you call it.
    for (let i = 1; i <= 3; i++) {
        await ensurePublished('api::show-tag.show-tag', { id: { $eq: -1 * i } }, {});
    }

    // quick sanity counts
    const count = async (modelUid) =>
        (await strapi.entityService.findMany(modelUid, { limit: 1, publicationState: 'preview' })) && // warm
        (await strapi.db.query(modelUid).count());

    log('Seed complete ✔');
    log('Users:', await strapi.db.query('plugin::users-permissions.user').count());
    log('Tags:', await count('api::tag.tag'));
    log('Shows:', await count('api::show.show'));
    log('Episodes:', await count('api::episode.episode'));
    log('Tracks:', await count('api::track.track'));
    log('TracklistItems:', await count('api::tracklist-item.tracklist-item'));
    log('Subscriptions:', await count('api::subscription.subscription'));
    log('Donations:', await count('api::donation.donation'));

    await strapi.destroy();
    process.exit(0);
}

main().catch((err) => {
    console.error(err);
    process.exit(1);
});