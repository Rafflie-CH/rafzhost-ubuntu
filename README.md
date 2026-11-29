# RafzHost · Ubuntu SSH (Railway)

Ubuntu 24.04 + OpenSSH + Node.js LTS + PM2  
Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## Important (baca dulu)

Railway sering **restrict trial / free workspace** yang deploy SSH / VPS-style service  
dengan pesan *unusual / suspicious activity*. **Tidak bisa di-appeal** — hanya hilang  
setelah upgrade ke **Hobby / Pro**.

Gunakan **paid plan** biar deploy stabil. Template ini bukan jaminan lolos filter Railway.

## Features

- Root SSH (port 22 TCP proxy)
- HTTP health `/health` (port 8080) biar service keliatan normal
- Node.js LTS + npm + PM2
- Folder `/root/bots`
- Optional hostname / secondary user / authorized_keys

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ROOT_PASSWORD` | **Yes** | Password root SSH |
| `HOSTNAME` | No | Custom hostname |
| `SSH_USERNAME` | No | User tambahan (**jangan** `root`) |
| `SSH_PASSWORD` | No | Password user tambahan |
| `AUTHORIZED_KEYS` | No | Public key SSH |

## Connect

1. Set `ROOT_PASSWORD`
2. Networking → TCP Proxy **22**
3. Optional: generate domain (HTTP health di `/health`)
4. `ssh root@<tcp-domain> -p <port>`

## Bot commands (setelah SSH)

```bash
mkdir -p /root/bots/nama_bot && cd /root/bots/nama_bot
wget "LINK_CATBOX" -O file.zip && unzip file.zip && rm file.zip
npm install
pm2 start npm --name "nama-bot" -- start
pm2 logs nama-bot
```

## License

MIT · RafzHost
