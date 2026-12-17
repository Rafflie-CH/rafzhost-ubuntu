# RafzHost · Node Runtime

Ubuntu 24.04 + Node.js LTS + PM2 for long-running processes.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- Node.js LTS + npm + PM2
- HTTP health at `/health` (port 8080)
- Working dir `/root/apps`
- Maintenance access on port **3022**

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ACCESS_KEY` | **Yes** | Main credential (legacy `ROOT_PASSWORD` works) |
| `HOSTNAME` | No | Custom hostname |
| `APP_USER` | No | Secondary user |
| `APP_PASS` | No | Secondary password |
| `AUTH_KEYS` | No | Public keys |
| `MAINT_PORT` | No | Default `3022` |

## Deploy

1. Set `ACCESS_KEY`
2. Deploy
3. `https://your-domain/health` → `{"status":"ok"}`
4. Networking → TCP Proxy **3022**
5. Connect:

```bash
ssh root@<tcp-host> -p <tcp-port>
```

Password = `ACCESS_KEY`

## Run an app

```bash
mkdir -p /root/apps/myapp && cd /root/apps/myapp
npm install
pm2 start npm --name myapp -- start
pm2 logs myapp
pm2 save
```

## License

MIT · RafzHost
