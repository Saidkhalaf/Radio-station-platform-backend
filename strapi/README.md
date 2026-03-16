# 🚀 Getting started with Strapi

Strapi comes with a full featured [Command Line Interface](https://docs.strapi.io/dev-docs/cli) (CLI) which lets you scaffold and manage your project in seconds.

## 🔐 Permissions Setup

**Important:** After installing, you need to configure API permissions for roles.

The application uses two main roles:
- **Authenticated**: Can view shows and episodes (tracklists hidden)
- **Supporter**: Can view everything including tracklists

### Automatic Setup (Recommended)

Permissions are automatically configured when you start Strapi:

```bash
npm run develop
```

Look for this message in the logs:
```
✅ Authenticated role permissions configured successfully
```

## Media uploads

This project uses Strapi's local upload provider in development, so uploaded files are stored in `strapi/public/uploads`.

The database only stores paths such as `/uploads/example.jpg`. Because the team shares a remote database, every developer also needs the matching files in `strapi/public/uploads` or existing image records will appear broken.

If someone cannot see existing photos after pulling the project:

1. Pull the latest files from `strapi/public/uploads`.
2. Make sure the folder exists locally before starting Strapi.
3. Restart Strapi after syncing the files.

For a longer-term fix, move media storage to a shared provider like S3 or Cloudinary instead of local disk.

---

### `develop`

Start your Strapi application with autoReload enabled. [Learn more](https://docs.strapi.io/dev-docs/cli#strapi-develop)

```
npm run develop
# or
yarn develop
```

### `start`

Start your Strapi application with autoReload disabled. [Learn more](https://docs.strapi.io/dev-docs/cli#strapi-start)

```
npm run start
# or
yarn start
```

### `build`

Build your admin panel. [Learn more](https://docs.strapi.io/dev-docs/cli#strapi-build)

```
npm run build
# or
yarn build
```

## ⚙️ Deployment

Strapi gives you many possible deployment options for your project including [Strapi Cloud](https://cloud.strapi.io). Browse the [deployment section of the documentation](https://docs.strapi.io/dev-docs/deployment) to find the best solution for your use case.

```
yarn strapi deploy
```

## 📚 Learn more

- [Resource center](https://strapi.io/resource-center) - Strapi resource center.
- [Strapi documentation](https://docs.strapi.io) - Official Strapi documentation.
- [Strapi tutorials](https://strapi.io/tutorials) - List of tutorials made by the core team and the community.
- [Strapi blog](https://strapi.io/blog) - Official Strapi blog containing articles made by the Strapi team and the community.
- [Changelog](https://strapi.io/changelog) - Find out about the Strapi product updates, new features and general improvements.

Feel free to check out the [Strapi GitHub repository](https://github.com/strapi/strapi). Your feedback and contributions are welcome!

## ✨ Community

- [Discord](https://discord.strapi.io) - Come chat with the Strapi community including the core team.
- [Forum](https://forum.strapi.io/) - Place to discuss, ask questions and find answers, show your Strapi project and get feedback or just talk with other Community members.
- [Awesome Strapi](https://github.com/strapi/awesome-strapi) - A curated list of awesome things related to Strapi.

---

<sub>🤫 Psst! [Strapi is hiring](https://strapi.io/careers).</sub>
