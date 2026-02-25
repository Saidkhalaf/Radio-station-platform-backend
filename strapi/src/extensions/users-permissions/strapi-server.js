'use strict';

module.exports = (plugin) => {
    const originalRegister = plugin.controllers.auth.register;

    plugin.controllers.auth.register = async (ctx) => {
        const { first_name, last_name, phone_number } = ctx.request.body;

        // Call original register
        await originalRegister(ctx);

        // After user is created, update extra fields
        if (ctx.response.body?.user?.id) {
            await strapi.entityService.update(
                'plugin::users-permissions.user',
                ctx.response.body.user.id,
                {
                    data: {
                        first_name,
                        last_name,
                        phone_number,
                    },
                }
            );
        }
    };

    return plugin;
};