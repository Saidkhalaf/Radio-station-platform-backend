export default {
  register() {},

  async bootstrap({ strapi }: { strapi: any }) {
    await setupRolePermissions(strapi);
  },
};

/**
 * Configure permissions for Authenticated and Supporter roles.
 * Authenticated can access public content and media links.
 * Supporter gets the same access plus tracks and tracklist items.
 */
async function setupRolePermissions(strapi: any) {
  try {
    const roles = await strapi.db.query('plugin::users-permissions.role').findMany({
      where: {
        name: {
          $in: ['Authenticated', 'Supporter'],
        },
      },
    });

    const authenticatedRole = roles.find((role: any) => role.name === 'Authenticated');
    const supporterRole = roles.find((role: any) => role.name === 'Supporter');

    if (!authenticatedRole && !supporterRole) {
      strapi.log.warn('Authenticated/Supporter roles not found, skipping permission setup');
      return;
    }

    const basePermissions = [
      { action: 'api::show.show.find' },
      { action: 'api::show.show.findOne' },
      { action: 'api::episode.episode.find' },
      { action: 'api::episode.episode.findOne' },
      { action: 'api::tag.tag.find' },
      { action: 'api::tag.tag.findOne' },
      { action: 'api::media-link.media-link.find' },
      { action: 'api::media-link.media-link.findOne' },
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

    strapi.log.info('Authenticated/Supporter role permissions configured successfully');
  } catch (error) {
    strapi.log.error('Error setting up Authenticated/Supporter permissions:', error);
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
