# RafzHost · Ubuntu Terminal

Ubuntu 22.04 + Node.js LTS + PM2  
Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Features

- Root access (TCP proxy **22** — add manually after deploy)
- HTTP health `/health` (port 8080)
- Node.js LTS + npm + PM2
- Folder `/root/bots`
- Optional hostname / secondary user / authorized_keys

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ROOT_PASSWORD` | **Yes** | Password root |
| `HOSTNAME` | No | Custom hostname |
| `SSH_USERNAME` | No | User tambahan (**jangan** `root`) |
| `SSH_PASSWORD` | No | Password user tambahan |
| `AUTHORIZED_KEYS` | No | Public key |

## Connect

1. Set `ROOT_PASSWORD`
2. Networking → TCP Proxy **22** (manual)
3. Optional: domain HTTP untuk `/health`
4. `ssh root@<tcp-host> -p <port>`

## Bot commands

```bash
mkdir -p /root/bots/nama_bot && cd /root/bots/nama_bot
wget "LINK" -O file.zip && unzip file.zip && rm file.zip
npm install
pm2 start npm --name "nama-bot" -- start
pm2 logs nama-bot
```

## License

MIT · RafzHost
