const EPISODE_UID = 'api::episode.episode';
const MEDIA_LINK_UID = 'api::media-link.media-link';
const MEDIA_LINKS_EPISODE_JOIN_TABLE = 'media_links_episode_lnk';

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

type WhereValue = {
  $eq?: unknown;
};

function unwrapWhereValue(value: unknown): unknown {
  if (value && typeof value === 'object' && '$eq' in (value as Record<string, unknown>)) {
    return (value as WhereValue).$eq;
  }

  return value;
}

function toId(value: unknown): number | null {
  const parsed = Number(unwrapWhereValue(value));
  return Number.isInteger(parsed) && parsed > 0 ? parsed : null;
}

function toDocumentId(value: unknown): string | null {
  const raw = unwrapWhereValue(value);

  if (typeof raw !== 'string') return null;
  const trimmed = raw.trim();
  return trimmed.length > 0 ? trimmed : null;
}

async function uniqueIds(values: unknown): Promise<number[]> {
  const items = Array.isArray(values) ? values : [values];
  const ids = new Set<number>();
  const documentIds = new Set<string>();

  for (const item of items) {
    if (typeof item === 'number' || typeof item === 'string') {
      const asId = toId(item);
      if (asId != null) {
        ids.add(asId);
      } else {
        const asDocumentId = toDocumentId(item);
        if (asDocumentId) documentIds.add(asDocumentId);
      }
      continue;
    }

    if (item && typeof item === 'object') {
      const ref = item as { id?: unknown; documentId?: unknown };
      const asId = toId(ref.id);
      const asDocumentId = toDocumentId(ref.documentId);

      if (asId != null) ids.add(asId);
      if (asDocumentId) documentIds.add(asDocumentId);
    }
  }

  if (documentIds.size > 0) {
    const rows = await strapi.db.query(MEDIA_LINK_UID).findMany({
      where: {
        documentId: {
          $in: Array.from(documentIds),
        },
      },
      select: ['id'],
    } as any);

    for (const row of rows ?? []) {
      const id = toId((row as { id?: unknown }).id);
      if (id != null) ids.add(id);
    }
  }

  return Array.from(ids);
}

async function resolveEpisodeRowIds(event: any): Promise<number[]> {
  const where = event?.params?.where ?? {};
  const directEpisodeId = toId(event?.result?.id ?? where?.id);

  let episodeDocumentId =
    toDocumentId(event?.result?.documentId) ??
    toDocumentId(where?.documentId);

  if (!episodeDocumentId && directEpisodeId) {
    const row = await strapi.db.query(EPISODE_UID).findOne({
      where: { id: directEpisodeId },
      select: ['documentId'],
    } as any);

    episodeDocumentId = toDocumentId((row as { documentId?: unknown } | null)?.documentId);
  }

  if (episodeDocumentId) {
    const rows = await strapi.db.query(EPISODE_UID).findMany({
      where: { documentId: episodeDocumentId },
      select: ['id'],
    } as any);

    const rowIds = Array.from(
      new Set(
        (rows ?? [])
          .map((row: { id?: unknown }) => toId(row.id))
          .filter((id): id is number => id != null)
      )
    );

    if (rowIds.length > 0) return rowIds;
  }

  return directEpisodeId ? [directEpisodeId] : [];
}

function mediaLinksEpisodeJoinQuery() {
  const schema = strapi.config.get('database.connection.connection.schema') as
    | string
    | undefined;

  if (schema) {
    return strapi.db.connection.withSchema(schema).table(MEDIA_LINKS_EPISODE_JOIN_TABLE);
  }

  return strapi.db.connection.table(MEDIA_LINKS_EPISODE_JOIN_TABLE);
}

async function currentMediaLinkIdsForEpisodeRows(episodeRowIds: number[]): Promise<number[]> {
  if (episodeRowIds.length === 0) return [];

  const rows = await mediaLinksEpisodeJoinQuery()
    .select('media_link_id')
    .whereIn('episode_id', episodeRowIds);

  return Array.from(
    new Set(
      (rows ?? [])
        .map((row: { media_link_id?: unknown }) => toId(row.media_link_id))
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

    const episodeRowIds = await resolveEpisodeRowIds(event);
    const [currentIds, disconnectedIds, connectedIds] = await Promise.all([
      currentMediaLinkIdsForEpisodeRows(episodeRowIds),
      uniqueIds(patch.disconnect),
      uniqueIds(patch.connect),
    ]);

    const nextIds = currentIds.filter((id) => !disconnectedIds.includes(id));

    for (const id of connectedIds) {
      if (!nextIds.includes(id)) nextIds.push(id);
    }

    return nextIds;
  }

  return uniqueIds(relation);
}

async function syncMediaLinksForEpisodeRows(episodeRowIds: number[], mediaLinkIds: number[]) {
  if (episodeRowIds.length === 0) return;

  if (mediaLinkIds.length > 0) {
    await mediaLinksEpisodeJoinQuery()
      .whereIn('media_link_id', mediaLinkIds)
      .whereNotIn('episode_id', episodeRowIds)
      .del();
  }

  await mediaLinksEpisodeJoinQuery().whereIn('episode_id', episodeRowIds).del();

  if (mediaLinkIds.length === 0) return;

  const rows = episodeRowIds.flatMap((episodeId) =>
    mediaLinkIds.map((mediaLinkId, index) => ({
      media_link_id: mediaLinkId,
      episode_id: episodeId,
      media_link_ord: index + 1,
    }))
  );

  await mediaLinksEpisodeJoinQuery().insert(rows);
}

async function syncMediaLinksForEpisode(event: any, mediaLinkIds: number[]) {
  const episodeRowIds = await resolveEpisodeRowIds(event);
  await syncMediaLinksForEpisodeRows(episodeRowIds, mediaLinkIds);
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

    if (mediaLinkIds == null) return;
    await syncMediaLinksForEpisode(event, mediaLinkIds);
  },

  async afterUpdate(event: any) {
    const mediaLinkIds = (event?.state?.mediaLinks as SyncState | undefined)?.mediaLinkIds;

    if (mediaLinkIds == null) return;
    await syncMediaLinksForEpisode(event, mediaLinkIds);
  },
};
