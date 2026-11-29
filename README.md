# ALICIAH — Deploy

One deploy-ready repo for running the ALICIAH bot anywhere, without ever
seeing readable bot code.

This repo holds only the loader (`index.obf.js`) and the files that deploy
it. The bot itself is never in this repo — the loader downloads the scrambled
bot bundle on every boot, hides it deep inside `node_modules`, and starts it.

The loader and the bot are scrambled. Their readable source is private.
Use this build as-is.

## Quick start (your own machine)

```bash
git clone https://github.com/xspace-tech/ALICIAH.git
cd ALICIAH
npm install
cp .env.example .env
# Edit .env and set SESSION_ID, BOT_NAME and PREFIX
npm start
```

Requirements: Node 20 or newer, and ffmpeg (required for stickers, audio
and video). The bot's own dependencies are installed by the loader at boot;
if you install them by hand, use the flag that skips the broken CUDA
download: `npm install --onnxruntime-node-install-cuda=skip`.

## How it works

1. The loader reads your session ID from `SESSION_ID` (or `.env`).
2. It downloads the scrambled bot bundle as a zip
   (overridable with `SPACE_LIVE_ZIP_URL`).
3. It extracts the bot into a fixed deep path inside `node_modules` and
   wipes that path clean on every boot, keeping only the bot's `data`,
   `session` and `database` folders — so your login, settings and history
   survive a fresh copy.
4. It installs the bot's dependencies and starts the bot as its own
   process. When the bot exits, the loader exits with the same code.
5. No session ID set? The bot still starts and shows its normal login menu
   (pairing code / clean session) instead of restoring from the remote.

## Sessions

- The bot's login lives in its `session` folder, kept on the volume (or on
  disk, on your own machine) across restarts and fresh extracts.
- When you pair a new session for a number, the old session is replaced
  and the new one is kept; the database stays the same.
- The `.env` holds the basics — `SESSION_ID` (the session ID / handle),
  `BOT_NAME` (the bot's name) and `PREFIX` (the command prefix) — plus
  presets for the auto-status, anti-delete and Alice settings (see
  `.env.example`). No database URL, no other session store.
- The bot reads `SESSION_ID` and `BOT_NAME` from the
  environment. `PREFIX` is passed through as the bot's `BOT_PREFIX`.
  The other presets are applied to the bot's settings on first boot
  (fresh deploy); after that, change them with the `.set` command while
  the bot runs — a restart never overwrites them.

## Where to run it

| Platform | Cost | File | Notes |
|---|---|---|---|
| Fly.io | ~$3.90/mo, $0 inside the $5/mo free allowance (card on file) | `fly.toml` | Recommended. One bigger machine + 1 GB volume. |
| Railway | ~$5/mo flat | `railway.json` | Needs a volume + ffmpeg in the build. |
| Heroku | $5/mo Eco worker | `app.json` + `Procfile` | Ephemeral filesystem — the session comes back from SESSION_ID on every boot; daily cycle, ~30–90 s offline. |
| Render | $7.25/mo fixed | `render.yaml` | Starter plan + 1 GB disk. The free tier sleeps and wipes the login. |
| Koyeb | ~$29/mo | `koyeb.yaml` | Included for completeness, not recommended on cost. The file is untested — check it against the Koyeb dashboard. |
| VPS / local | Your own call | Steps above | No company names listed — any VPS works. |

Every platform runs the same thing: the loader as a worker process
(`node index.obf.js`). The bot has no HTTP port to serve. Each platform
needs two things: a persistent volume and ffmpeg in the build. The volume
is mounted at the loader's hidden-store path (`node_modules/.xstore`) so
the login survives restarts — mounting it at the app directory would hide
the deployed code. Vercel is not supported: serverless has no persistent
process, the disk is ephemeral, and there is no ffmpeg.

## Configuration

`config.json` holds the repo's settings in one place: the session handle
env var, the Neon mode (`byod` by default), the runtime (Node 20, ffmpeg),
and the per-platform costs. Environment variables always win over the file,
so you can override anything without editing it.

Note: the shipped loader reads environment variables and `.env` today;
`config.json` documents the defaults it is built to. If the loader later
reads the file at boot, nothing in it needs to change.

## What is NOT in this repo

No bot source, no session data, no `.env` with real values, no connection
string, no phone number, no handle. If you find one, open an issue — it
does not belong here.

## License

MIT — see `LICENSE`.
