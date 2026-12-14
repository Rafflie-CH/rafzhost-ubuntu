# RafzHost · Node Runtime

Ubuntu 24.04 base image with Node.js LTS and PM2. Built for long-running Node processes.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- Node.js LTS + npm + PM2 preinstalled
- HTTP health check at `/health` (port 8080)
- Working directory: `/root/apps`
- Optional secondary user and key-based access

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ACCESS_KEY` | **Yes** | Main access credential (legacy: `ROOT_PASSWORD` still works) |
| `HOSTNAME` | No | Custom hostname |
| `APP_USER` | No | Secondary user name (legacy: `SSH_USERNAME`) |
| `APP_PASS` | No | Secondary user password (legacy: `SSH_PASSWORD`) |
| `AUTH_KEYS` | No | Public key(s) (legacy: `AUTHORIZED_KEYS`) |

## Deploy

1. Set `ACCESS_KEY` in service Variables
2. Deploy the service
3. Hit the public domain on `/health` — should return `{"status":"ok"}`
4. Use the credential to manage processes inside the container

## Run an app

```bash
mkdir -p /root/apps/myapp && cd /root/apps/myapp
# drop your code
npm install
pm2 start npm --name myapp -- start
pm2 logs myapp
pm2 save
```

## License

MIT · RafzHost
