# RafzHost · Node Runtime

Ubuntu 24.04 + Node.js LTS + PM2 with **browser terminal** (no SSH client needed).

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

Open terminal UI: [openterminal.rafzhost.my.id](https://openterminal.rafzhost.my.id)

## Features

- Node.js LTS + npm + PM2
- Browser terminal on the public Railway URL
- Working dir `/root/apps`

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ACCESS_KEY` | **Yes** | Terminal password (user `root`) |
| `HOSTNAME` | No | Custom hostname |
| `APP_USER` / `APP_PASS` | No | Secondary user |

## Deploy

1. Set `ACCESS_KEY`
2. Deploy (HTTP only — **no TCP proxy**)
3. Open [openterminal.rafzhost.my.id](https://openterminal.rafzhost.my.id)
4. Paste your Railway URL + `ACCESS_KEY` → Connect

Or open the Railway domain directly and login `root` / `ACCESS_KEY`.

## Run an app

```bash
mkdir -p /root/apps/myapp && cd /root/apps/myapp
npm install
pm2 start npm --name myapp -- start
pm2 save
```

## License

MIT · RafzHost
