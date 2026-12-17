# Deploy and Host RafzHost Node Runtime on Railway

Lightweight **Ubuntu 24.04 + Node.js LTS + PM2** base for Railway. Fast deploy, minimal image, ready for long-running Node processes.

![RafzHost](https://img101.pixhost.cc/images/77/546441106_skyzopedia.jpg)

## About Hosting RafzHost

Clean Ubuntu 24.04 image with Node.js LTS, npm and PM2 preinstalled. Ideal for bots, workers, and small Node services that need a persistent process manager.

## Common Use Cases

- Long-running Node bots and workers
- Apps managed with PM2
- Lightweight Node process host

## Dependencies for RafzHost Node Runtime

- Set `ACCESS_KEY` (required)
- Optional: `HOSTNAME`, `APP_USER` + `APP_PASS`, `AUTH_KEYS`
- Healthcheck path: `/health`

### Deployment Dependencies

Railway workspace with available usage credits. After deploy, the service exposes an HTTP health endpoint on port 8080. For maintenance access, add a TCP proxy on port **3022** in Networking.

### Implementation Details

```bash
pm2 list
node -v
```

Health: `GET /health` → `{"status":"ok"}`

Maintenance (after TCP proxy 3022):

```bash
ssh root@<tcp-host> -p <tcp-port>
```

## Why Deploy RafzHost Node Runtime on Railway?

Railway handles build, deploy, networking and scaling so you can focus on the application. One platform for the runtime, process manager, and public endpoint without extra infrastructure setup.

Telegram: t.me/Rafzbotz · t.me/RafzHost  
© RafzHost
