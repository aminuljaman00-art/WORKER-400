# bkash-loan-app

A loan application platform (Nagad/bKash-style) built with React + Express + Firebase Firestore. Originally created in Google AI Studio.

## Stack

- **Frontend**: React 19 + TypeScript + Vite (port 5000)
- **Backend**: Express 5 (port 3000) — API + PostgreSQL sync
- **Database**: Replit PostgreSQL (tables: `sessions`, `blocked_ips`, `settings`)
- **Styling**: Tailwind CSS (CDN), Lucide React icons, Motion animations

## How to run

Use Node.js 22 or newer. This project uses npm and the committed `package-lock.json`;
run `npm ci` for a clean, reproducible install. Do not use the empty Bun lockfile
or legacy peer-dependency bypasses.

For development, run `npm run dev`:

```
npm run dev
```

- Vite dev server starts on **port 5000** (preview pane)
- Express API server starts on **port 3000**
- Vite proxies `/api/*` requests to Express

For deployment, run `npm run build` and then `npm start`. The frontend is built
to `dist/public`, which Express serves. The deployment must provide `DATABASE_URL`;
Replit provides the public `PORT` value.

## Project structure

- `server.cjs` — Express server (API routes + Firestore listeners)
- `src/` — React frontend source
- `App.tsx` / `components/` — UI components
- `data/` — Local data files
- `firebase-applet-config.json` — Firebase project config (committed)
- `dist/public/` — Production build output (served by Express when present)

## User preferences

- Keep the existing project structure and stack.
