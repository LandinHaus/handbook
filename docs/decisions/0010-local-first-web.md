# 0010 Local-first web apps

## Status

Accepted.

## Context

The web apps need no account and no server to work. A server that stores personal data brings accounts, authentication, backups and data-protection duties. No feature of these apps needs data on several devices.

## Decision

- Web apps are static, work offline and keep user data on the device. No account is needed.
- Apps ship as responsive web apps that install as PWAs. There are no native apps.
- A local tool with a browser UI ships as a Node app started with `npx`, not as a desktop shell.
- User data lives in IndexedDB through Dexie. One store interface is the only module that imports Dexie.
- Every kind of user data exports to a versioned JSON file and imports again, validated against its schema first (see [0009](0009-versioned-formats.md)).
- The export file is the real backup. The app asks for `navigator.storage.persist()` and tells the user when the browser refuses.
- A record can be shared as a link that carries its data in the URL fragment, which browsers never send to a server.
- Serwist builds the service worker with a revisioned precache per build. An update waits until the user confirms it.
- The service worker never opens IndexedDB.

## Consequences

- No personal data sits on a server, so there is nothing there to secure, back up or delete.
- Browsers can evict origin data, so users must export to keep their data safe.
- Moving the app to another origin strands every user's data, because IndexedDB is per origin.

## Rejected

- Server storage: accounts, authentication, backups and data-protection duties, with no feature that needs sync.
- `localStorage` only: strings only and a small quota.
- Files only, with no browser storage: every visit starts empty.
- `idb` or raw IndexedDB: versioning, upgrade tests and multi-tab handling stay own code.
- OPFS or SQLite in the browser: a worker and a second persistence path.
- `vite-plugin-pwa`: prerender order bugs.
- Workbox directly: type errors under `exactOptionalPropertyTypes` and few releases.
- An own service worker: no revision diff, so every release downloads the whole app again.
- Electron: frequent majors, an embedded Node that trails the CLI's runtime, and its own Chromium.
