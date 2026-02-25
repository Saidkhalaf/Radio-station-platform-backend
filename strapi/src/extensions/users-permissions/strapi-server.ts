export default (plugin: any) => {
    strapi.log.info('✅ users-permissions register override LOADED');

    const originalRegister = plugin.controllers.auth.register;

    plugin.controllers.auth.register = async (ctx: any) => {
        const { first_name, last_name, phone_number, ...rest } = ctx.request.body || {};

        // prevent Strapi register validator from seeing custom keys
        ctx.request.body = rest;

        await originalRegister(ctx);

        const userId = ctx.response?.body?.user?.id;
        if (userId) {
            await strapi.entityService.update('plugin::users-permissions.user', userId, {
                data: { first_name, last_name, phone_number },
            });
        }
    };

    return plugin;
};