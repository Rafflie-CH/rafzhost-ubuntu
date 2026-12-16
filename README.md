# RafzHost · Node Runtime

Ubuntu 24.04 + Node.js LTS + PM2 for long-running processes.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- Node.js LTS + npm + PM2
- HTTP health at `/health` (port 8080)
- Working dir `/root/apps`
- Maintenance access on port **2222**

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ACCESS_KEY` | **Yes** | Main credential (legacy `ROOT_PASSWORD` works) |
| `HOSTNAME` | No | Custom hostname |
| `APP_USER` | No | Secondary user (legacy `SSH_USERNAME`) |
| `APP_PASS` | No | Secondary password (legacy `SSH_PASSWORD`) |
| `AUTH_KEYS` | No | Public keys (legacy `AUTHORIZED_KEYS`) |

## Deploy

1. Set `ACCESS_KEY`
2. Deploy
3. Check `https://your-domain/health` → `{"status":"ok"}`
4. Networking → add **TCP Proxy port 2222**
5. Connect:

```bash
ssh root@<tcp-host> -p <tcp-port>
```

Password = value of `ACCESS_KEY`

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
