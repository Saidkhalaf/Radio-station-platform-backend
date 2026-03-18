export default {
  register() {},

  async bootstrap({ strapi }: { strapi: any }) {
    await setupRolePermissions(strapi);
  },
};

type StrapiRole = {
  id: number;
  name?: string | null;
  type?: string | null;
};

function normalizeRoleValue(value: unknown): string {
  return String(value ?? '').trim().toLowerCase();
}

function findRoleBySlug(roles: StrapiRole[], roleSlug: string): StrapiRole | undefined {
  const normalizedSlug = normalizeRoleValue(roleSlug);

  return roles.find((role) => {
    const roleName = normalizeRoleValue(role.name);
    const roleType = normalizeRoleValue(role.type);

    return roleName === normalizedSlug || roleType === normalizedSlug;
  });
}

/**
 * Configure permissions for Authenticated, Supporter and Radiohost roles.
 * Authenticated can access public content and media links.
 * Supporter and Radiohost get the same access plus tracks and tracklist items.
 */
async function setupRolePermissions(strapi: any) {
  try {
    const roles = await strapi.db.query('plugin::users-permissions.role').findMany({
      select: ['id', 'name', 'type'],
    });

    const authenticatedRole = findRoleBySlug(roles, 'authenticated');
    const supporterRole = findRoleBySlug(roles, 'supporter');
    const radiohostRole = findRoleBySlug(roles, 'radiohost');

    if (!authenticatedRole && !supporterRole && !radiohostRole) {
      strapi.log.warn(
        'Authenticated/Supporter/Radiohost roles not found, skipping permission setup'
      );
      return;
    }

    const basePermissions = [
      // Needed by the frontend auth context after login.
      { action: 'plugin::users-permissions.user.me' },
      { action: 'plugin::users-permissions.auth.changePassword' },
      { action: 'api::show.show.find' },
      { action: 'api::show.show.findOne' },
      { action: 'api::episode.episode.find' },
      { action: 'api::episode.episode.findOne' },
      { action: 'api::tag.tag.find' },
      { action: 'api::tag.tag.findOne' },
      { action: 'api::media-link.media-link.find' },
      { action: 'api::media-link.media-link.findOne' },
      { action: 'api::donation.donation.find' },
    ];

    const supporterOnlyPermissions = [
      { action: 'api::track.track.find' },
      { action: 'api::track.track.findOne' },
      { action: 'api::tracklist-item.tracklist-item.find' },
      { action: 'api::tracklist-item.tracklist-item.findOne' },
    ];

    if (authenticatedRole) {
      await setPermissions(strapi, authenticatedRole, basePermissions, true);
      await setPermissions(strapi, authenticatedRole, supporterOnlyPermissions, false);
    }

    if (supporterRole) {
      await setPermissions(
        strapi,
        supporterRole,
        [...basePermissions, ...supporterOnlyPermissions],
        true
      );
    }

    if (radiohostRole) {
      await setPermissions(
        strapi,
        radiohostRole,
        [...basePermissions, ...supporterOnlyPermissions],
        true
      );
    }

    strapi.log.info(
      'Authenticated/Supporter/Radiohost role permissions configured successfully'
    );
  } catch (error) {
    strapi.log.error('Error setting up Authenticated/Supporter/Radiohost permissions:', error);
  }
}

async function setPermissions(
  strapi: any,
  role: any,
  permissions: Array<{ action: string }>,
  enabled: boolean
) {
  for (const permission of permissions) {
    const existing = await strapi.db
      .query('plugin::users-permissions.permission')
      .findOne({
        where: {
          action: permission.action,
          role: role.id,
        },
      });

    if (existing) {
      if (existing.enabled !== enabled) {
        await strapi.db.query('plugin::users-permissions.permission').update({
          where: { id: existing.id },
          data: { enabled },
        });
      }
    } else {
      await strapi.db.query('plugin::users-permissions.permission').create({
        data: {
          action: permission.action,
          role: role.id,
          enabled,
        },
      });
    }

    strapi.log.info(
      `${enabled ? 'Enabled' : 'Disabled'} permission: ${permission.action} for ${role.name}`
    );
  }
}
