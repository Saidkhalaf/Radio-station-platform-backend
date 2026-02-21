# Moderator Show Management Implementation

## Overview

This merge request implements show management functionality using Strapi CMS. It allows moderators to create, edit, and publish radio shows according to the project requirements.

---

## Moderator Role

A new role "Moderator" was created in the Strapi Administration Panel.

Permissions granted:

- Create Show
- Read Show
- Update Show
- Manage Episodes
- Manage Tracks
- Manage Show_tags
- Access Media Library

Restrictions:

- No access to user management
- No access to roles
- No access to payment data
- No access to system settings

This follows the principle of least privilege.

---

## Show Content Type

The Show content type includes:

- Title
- Description
- Episodes
- ImageUrl
- Start time
- End time
- Tracks
- Show_tags

Draft & Publish feature is enabled.

---

## Draft & Publish Behavior Verification

API endpoint tested:

GET http://localhost:1337/api/shows

Results:

- Draft shows are NOT visible
- Published shows ARE visible
- Unpublished shows are hidden automatically

This confirms correct CMS and API behavior.

---

## User Stories Implemented

- Create Show
- Edit Show
- Publish / Unpublish Show

All stories tested successfully using Moderator role.
