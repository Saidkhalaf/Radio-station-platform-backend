export default (config, { strapi }) => {
  return async (ctx, next) => {
    // Skip authentication for non-billing routes
    if (!ctx.request.url.includes('/billing/')) {
      return await next();
    }

    const token = ctx.request.header.authorization?.replace('Bearer ', '');
    
    if (!token) {
      return ctx.unauthorized('No token provided');
    }

    try {
      const decoded = await strapi.plugins['users-permissions'].services.jwt.verify(token);
      
      // Fetch user
      const user = await strapi.query('plugin::users-permissions.user').findOne({
        where: { id: decoded.id },
      });

      if (!user) {
        return ctx.unauthorized('User not found');
      }

      // Set user in context
      ctx.state.user = user;
      
      return await next();
    } catch (err) {
      return ctx.unauthorized('Invalid token');
    }
  };
};
