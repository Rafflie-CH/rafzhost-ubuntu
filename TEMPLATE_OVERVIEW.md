# Deploy and Host RafzHost Node Runtime on Railway

Lightweight **Ubuntu 24.04 + Node.js LTS + PM2** base for Railway. Fast deploy, minimal image, ready for long-running Node processes.

![RafzHost](https://img101.pixhost.cc/images/77/546441106_skyzopedia.jpg)

## About Hosting RafzHost

Clean Ubuntu 24.04 image with Node.js LTS, npm and PM2 preinstalled. Ideal for bots, workers, and small Node services that need a persistent process manager.

## Common Use Cases

- Long-running Node bots and workers
- Apps managed with PM2
- Lightweight Node process host

## Setup

- Set `ACCESS_KEY` (required)
- Optional: `HOSTNAME`, `APP_USER` + `APP_PASS`, `AUTH_KEYS`

### After deploy

```bash
pm2 list
node -v
```

Health check: `GET /health` → `{"status":"ok"}`

## Why Railway

Railway handles build, deploy, networking and scaling so you can focus on the app.

Telegram: t.me/Rafzbotz · t.me/RafzHost  
© RafzHost
