# ALICIAH

![Typing SVG](https://readme-typing-svg.demolab.com?font=Rockwell&size=45&pause=1000&color=33ff00&center=true&width=800&height=80&lines=ALICIAH+AI;Multi+Device+Whatsapp+Bot;Powered+by+XCASPER+SPACE)

![ALICIAH](https://u.pone.rs/kjntpvyw.jpeg)

---

![Typing SVG](https://readme-typing-svg.demolab.com/?lines=Deploy+the+bot+on+any+panel+easily;One+session%2C+one+command%2C+one+bot)

---

ALICIAH AI is a multi-device WhatsApp bot. It runs on your own session and answers with the Alice chatbot, makes and converts stickers, downloads from YouTube, Instagram, Facebook, TikTok, Spotify and more, recognises songs, reads view-once messages, manages groups, watches statuses, and brings deleted messages back. The bot code itself is private — this repo holds only the loader and the files that deploy it, so you can run the bot anywhere without ever seeing readable bot code.

> Quick Actions

| Action | Link |
|--------|------|
| **Fork Repository** | [![Fork Repo](https://img.shields.io/badge/Fork%20Repo-24292e?style=for-the-badge&logo=github&logoColor=white)](https://github.com/xspace-tech/ALICIAH/fork) |
| **Download ZIP** | [![Download](https://img.shields.io/badge/Download-2ea043?style=for-the-badge&logo=github&logoColor=white)](https://github.com/xspace-tech/ALICIAH/archive/refs/heads/main.zip) |

---

> 🌐 Deployment Options

| Platform | Button |
|----------|--------|
| **Heroku** | [![Deploy](https://www.herokucdn.com/deploy/button.svg)](https://heroku.com/deploy?template=https://github.com/xspace-tech/ALICIAH) |
| **Render** | [![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy?repo=https://github.com/xspace-tech/ALICIAH) |
| **Fly.io** | [![Fly.io](https://img.shields.io/badge/Fly.io-241a2f?style=for-the-badge&logo=flydotio&logoColor=white)](https://fly.io/docs/) |

Heroku uses `app.json` + `Procfile`. Render uses `render.yaml`. Fly.io uses `fly.toml` + the `Dockerfile`. Railway and Koyeb files are also in the repo. Every platform runs the same thing: the loader as a worker process (`node index.js`). The bot has no HTTP port to serve. Each platform needs two things: a persistent volume and ffmpeg in the build. The volume is mounted at the loader's store path (`node_modules/.xstore`) so the login survives restarts — mounting it at the app directory would hide the deployed code. Vercel is not supported: serverless has no persistent process, the disk is ephemeral, and there is no ffmpeg.

---

> 🔑 Session & Pairing

| Method | Button |
|--------|--------|
| **Pair Code** | [![Pair Code](https://img.shields.io/badge/Pair%20Code-1a1a4e?style=for-the-badge&logo=whatsapp&logoColor=white)](https://pairing.xcasper.space) |
| **QR Code** | [![QR Code](https://img.shields.io/badge/QR%20Code-1a1a4e?style=for-the-badge&logo=whatsapp&logoColor=white)](https://pairing.xcasper.space) |

Get your session ID at **https://pairing.xcasper.space**, then set it as `SESSION_ID`. No session ID set? The bot still starts and shows its normal login menu (pairing code / clean session) instead.

---

## Quick start (your own machine)

```bash
git clone https://github.com/xspace-tech/ALICIAH.git
cd ALICIAH
npm install
cp .env.example .env
# Edit .env and set SESSION_ID, BOT_NAME and PREFIX
npm start
```

Requirements: Node 20 or newer, and ffmpeg (required for stickers, audio and video).

## How it works

1. The loader reads your session ID from `SESSION_ID` (or `.env`).
2. It downloads the bot as a zip (overridable with `SPACE_LIVE_ZIP_URL`).
3. It extracts the bot into a fixed deep path inside `node_modules` and wipes that path clean on every boot, keeping only the bot's `data`, `session` and `database` folders — so your login, settings and history survive a fresh copy.
4. It installs the bot's dependencies and starts the bot as its own process. When the bot exits, the loader exits with the same code.
5. The loader applies your presets to the bot's settings on first boot (fresh deploy); after that, change them with the `.set` command while the bot runs — a restart never overwrites them.

## Configuration

Copy `.env.example` to `.env` and fill in your own values. The only required one is `SESSION_ID`.

- `SESSION_ID` — the session ID / handle for the bot (required).
- `BOT_NAME` — the bot's name, shown in its replies.
- `PREFIX` — the command prefix the bot listens for (e.g. `.` or `,`).
- `AUTOVIEW_STATUS`, `AUTO_LIKE_STATUS`, `AUTO_REPLY_STATUS`, `STATUS_LIKE_EMOJIS`, `AUTO_VIEW_GROUP_STATUS`, `AUTO_LIKE_GROUP_STATUS`, `STATUS_REPLY_TEXT` — auto status presets.
- `ANTI_DELETE_ENABLED`, `ANTI_DELETE_MODE` — anti-delete presets (`samechat` or `dm`).
- `ALICE_ENABLED` — the Alice chatbot on or off.

`config.json` holds the repo's settings in one place. Environment variables always win over the file, so you can override anything without editing it.

## What is NOT in this repo

No bot source, no session data, no `.env` with real values, no connection string, no phone number, no handle. If you find one, open an issue — it does not belong here.

---

> 💬 Support & Community

| Platform | Link |
|----------|------|
| **Telegram** | [![Telegram](https://img.shields.io/badge/Telegram-0088cc?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/xcasperspace) |
| **GitHub Issues** | [![Issues](https://img.shields.io/badge/Issues-24292e?style=for-the-badge&logo=github&logoColor=white)](https://github.com/xspace-tech/ALICIAH/issues) |

---

Built with ❤️ by XSPACE TECH KE

## License

MIT — see `LICENSE`.
