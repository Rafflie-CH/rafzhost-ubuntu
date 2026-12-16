# RafzHost · Node Runtime

Ubuntu 24.04 + Node.js LTS + PM2. Long-running process host with browser terminal.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- Node.js LTS + npm + PM2
- Browser terminal on the public URL (login with `root` / `ACCESS_KEY`)
- Working dir `/root/apps`
- Optional secondary user

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ACCESS_KEY` | **Yes** | Password for terminal login (and root) |
| `HOSTNAME` | No | Custom hostname |
| `APP_USER` | No | Secondary user |
| `APP_PASS` | No | Secondary password |
| `AUTH_KEYS` | No | Public keys (only if ENABLE_SHELL=1) |
| `ENABLE_SHELL` | No | Set `1` only if you need classic shell port (not recommended) |

## Deploy

1. Set `ACCESS_KEY`
2. Deploy
3. Open the Railway public domain in a browser
4. Login: user `root`, password = value of `ACCESS_KEY`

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
