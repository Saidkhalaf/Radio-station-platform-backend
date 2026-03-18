export default {
    async me(ctx) {
        const authHeader = ctx.request.header.authorization;

        if (!authHeader || !authHeader.startsWith('Bearer ')) {
            return ctx.unauthorized('No authorization token provided');
        }

        const token = authHeader.replace('Bearer ', '');

        try {
            const decoded = await strapi.plugins['users-permissions'].services.jwt.verify(token);

            const user = await strapi.db.query('plugin::users-permissions.user').findOne({
                where: { id: decoded.id },
                select: [
                    'id',
                    'username',
                    'email',
                    'first_name',
                    'last_name',
                    'phone_number',
                    'confirmed',
                    'blocked',
                ],
                populate: {
                    role: {
                        select: ['id', 'name', 'description', 'type'],
                    },
                },
            });

            if (!user) {
                return ctx.unauthorized('User not found');
            }

            ctx.body = user;
        } catch {
            return ctx.unauthorized('Invalid or expired token');
        }
    },
};
