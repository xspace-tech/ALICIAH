# Shared build for Fly.io, Render, Railway and Koyeb.
# Node 20 + ffmpeg (ffmpeg is required for stickers, audio and video).
# The bot's own dependencies are installed at runtime by the loader inside
# its hidden path, with the documented install flag.

FROM node:20-slim

RUN apt-get update \
  && apt-get install -y --no-install-recommends ffmpeg ca-certificates \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json ./
RUN npm install --omit=dev

COPY index.js config.json ./

CMD ["node", "index.js"]
