const EPISODE_UID = 'api::episode.episode';
const MEDIA_LINK_UID = 'api::media-link.media-link';

type SyncState = {
  mediaLinkIds: number[] | null;
};

type RelationValue =
  | number
  | string
  | { id?: number | string; documentId?: string }
  | Array<number | string | { id?: number | string; documentId?: string }>
  | {
      set?: Array<number | string | { id?: number | string; documentId?: string }>;
      connect?: Array<number | string | { id?: number | string; documentId?: string }>;
      disconnect?: Array<number | string | { id?: number | string; documentId?: string }>;
    };

function toId(value: unknown): number | null {
  const parsed = Number(value);
  return Number.isInteger(parsed) && parsed > 0 ? parsed : null;
}

function uniqueIds(values: unknown): number[] {
  const items = Array.isArray(values) ? values : [values];
  const ids = items
    .map((item) => {
      if (typeof item === 'number' || typeof item === 'string') return toId(item);
      if (item && typeof item === 'object') return toId((item as { id?: unknown }).id);
      return null;
    })
    .filter((value): value is number => value != null);

  return Array.from(new Set(ids));
}

async function currentMediaLinkIdsForEpisode(episodeId: number): Promise<number[]> {
  const rows = await strapi.db.query(MEDIA_LINK_UID).findMany({
    where: {
      episode: {
        id: episodeId,
      },
    },
    select: ['id'],
  } as any);

  return Array.from(
    new Set(
      (rows ?? [])
        .map((row: { id?: unknown }) => toId(row.id))
        .filter((value): value is number => value != null)
    )
  );
}

async function resolveDesiredMediaLinkIds(event: any): Promise<number[] | null> {
  const data = event?.params?.data ?? {};

  if (!Object.prototype.hasOwnProperty.call(data, 'media_links')) {
    return null;
  }

  const relation = data.media_links as RelationValue;

  if (Array.isArray(relation)) {
    return uniqueIds(relation);
  }

  if (relation && typeof relation === 'object') {
    const patch = relation as {
      set?: unknown[];
      connect?: unknown[];
      disconnect?: unknown[];
    };

    if (Array.isArray(patch.set)) {
      return uniqueIds(patch.set);
    }

    const episodeId = toId(event?.params?.where?.id ?? event?.result?.id);
    const currentIds = episodeId ? await currentMediaLinkIdsForEpisode(episodeId) : [];
    const nextIds = currentIds.filter((id) => !uniqueIds(patch.disconnect).includes(id));

    for (const id of uniqueIds(patch.connect)) {
      if (!nextIds.includes(id)) nextIds.push(id);
    }

    return nextIds;
  }

  const singleId = toId(relation);
  return singleId ? [singleId] : [];
}

async function syncMediaLinksForEpisode(episodeId: number, mediaLinkIds: number[]) {
  const currentIds = await currentMediaLinkIdsForEpisode(episodeId);
  const idsToDisconnect = currentIds.filter((id) => !mediaLinkIds.includes(id));
  const idsToConnect = mediaLinkIds.filter((id) => !currentIds.includes(id));

  await Promise.all([
    ...idsToDisconnect.map((id) =>
      strapi.db.query(MEDIA_LINK_UID).update({
        where: { id },
        data: { episode: null },
      } as any)
    ),
    ...idsToConnect.map((id) =>
      strapi.db.query(MEDIA_LINK_UID).update({
        where: { id },
        data: { episode: episodeId },
      } as any)
    ),
  ]);
}

export default {
  async beforeCreate(event: any) {
    event.state ??= {};
    event.state.mediaLinks = {
      mediaLinkIds: await resolveDesiredMediaLinkIds(event),
    } satisfies SyncState;
  },

  async beforeUpdate(event: any) {
    event.state ??= {};
    event.state.mediaLinks = {
      mediaLinkIds: await resolveDesiredMediaLinkIds(event),
    } satisfies SyncState;
  },

  async afterCreate(event: any) {
    const mediaLinkIds = (event?.state?.mediaLinks as SyncState | undefined)?.mediaLinkIds;
    const episodeId = toId(event?.result?.id);

    if (!episodeId || mediaLinkIds == null) return;
    await syncMediaLinksForEpisode(episodeId, mediaLinkIds);
  },

  async afterUpdate(event: any) {
    const mediaLinkIds = (event?.state?.mediaLinks as SyncState | undefined)?.mediaLinkIds;
    const episodeId = toId(event?.result?.id ?? event?.params?.where?.id);

    if (!episodeId || mediaLinkIds == null) return;
    await syncMediaLinksForEpisode(episodeId, mediaLinkIds);
  },
};
