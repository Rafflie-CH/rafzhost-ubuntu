# RafzHost · Ubuntu Runtime

Ubuntu 24.04 + Node.js LTS + PM2 + OpenSSH for Railway.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- OpenSSH (listen **2222** by default — set TCP proxy to **2222**)
- HTTP `/health` on port **8080** (Railway public HTTP domain)
- Node.js LTS + npm + **PM2** preinstalled
- `/root/bots` + `/root/apps` ready
- git, curl, vim, nano, htop, tmux, neofetch
- Optional hostname / authorized_keys / secondary user

## Variables

| Name | Required | Default | Notes |
|------|----------|---------|--------|
| `SSH_PASSWORD` | **Yes** | — | Login password |
| `SSH_PORT` | No | `2222` | Internal SSH port — **TCP proxy must match** |
| `SSH_USER` | No | `root` | Login user |
| `HOSTNAME` | No | — | Custom hostname |
| `AUTHORIZED_KEYS` | No | — | Public key(s) |
| `ROOT_PASSWORD` | No | — | Alias of `SSH_PASSWORD` |

## Deploy

1. Set **`SSH_PASSWORD`**
2. Networking → **TCP Proxy** → application port **`2222`** (same as `SSH_PORT`)
3. HTTP domain (auto) → `/health` returns JSON
4. Connect:

```bash
ssh -p <RAILWAY_TCP_PROXY_PORT> root@<RAILWAY_TCP_PROXY_DOMAIN>
```

## After login (already installed)

```bash
node -v
pm2 -v
mkdir -p /root/bots/mybot && cd /root/bots/mybot
pm2 start app.js --name mybot
pm2 save
```

No need to reinstall Node/PM2 after deploy.

## License

MIT · RafzHost

Portions adapted from [TailsXVIP/ubuntu-ssh-railway](https://github.com/TailsXVIP/ubuntu-ssh-railway). See `NOTICE`.
