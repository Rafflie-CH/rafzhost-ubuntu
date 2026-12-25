# Deploy and Host RafzHost Ubuntu Runtime on Railway

**Ubuntu 24.04** with Node.js LTS, PM2 and OpenSSH. HTTP health on 8080, SSH on 2222 via TCP proxy. Ready for bots and long-running Node processes.

![RafzHost](https://img101.pixhost.cc/images/77/546441106_skyzopedia.jpg)

## About Hosting RafzHost Ubuntu Runtime

Clean Ubuntu 24.04 image with OpenSSH, Node.js LTS, npm and PM2. SSH listens on port 2222 (configurable). Railway TCP proxy maps a public host:port to 2222. An HTTP `/health` endpoint runs on 8080 so the service has a normal public HTTP domain.

## Common Use Cases

- Node bots and workers managed with PM2
- Lightweight remote Linux shell over SSH
- Scripts and automation that need a persistent process manager

## Dependencies for RafzHost Ubuntu Runtime

- Set `SSH_PASSWORD` (required)
- Optional: `SSH_PORT` (default 2222), `SSH_USER` (default root), `HOSTNAME`, `AUTHORIZED_KEYS`
- After deploy: TCP Proxy → application port **2222**
- Healthcheck path: `/health`

### Deployment Dependencies

Railway project with usage credits. Add a TCP proxy targeting internal port 2222. Public HTTP domain serves `/health`.

### Implementation Details

```bash
ssh -p <TCP_PROXY_PORT> root@<TCP_PROXY_HOST>
pm2 list
node -v
curl http://localhost:8080/health
```

## Why Deploy RafzHost Ubuntu Runtime on Railway?

Railway handles build, deploy, networking and scaling. One service gives you a Node runtime, process manager, HTTP health endpoint and SSH access without managing your own VPS.

Telegram: t.me/Rafzbotz · t.me/RafzHost  
© RafzHost
