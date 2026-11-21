<p align="center">
  <img src="https://img101.pixhost.cc/images/77/546441106_skyzopedia.jpg" alt="RafzHost" width="100%"/>
</p>

<p align="center">
  <h1 align="center">RafzHost · Lightweight Ubuntu SSH</h1>
</p>

<p align="center">
  <b>Ultra-light Ubuntu 24.04 SSH server for Railway</b><br/>
  Root access · Node.js LTS + PM2 · Ready for bots · Fast deploy
</p>

<p align="center">
  <img src="https://img.shields.io/badge/platform-Railway-blue" alt="Platform">
  <img src="https://img.shields.io/badge/Ubuntu-24.04-orange" alt="Ubuntu">
  <img src="https://img.shields.io/badge/SSH-OpenSSH-green" alt="SSH">
  <img src="https://img.shields.io/badge/Node.js-LTS-brightgreen" alt="Node">
  <img src="https://img.shields.io/badge/PM2-included-success" alt="PM2">
  <img src="https://img.shields.io/badge/license-MIT-blue" alt="License">
</p>

---

Super lightweight Docker image for **Railway** based on **Ubuntu 24.04** with SSH enabled.  
Root access + Node.js LTS + PM2 + folder `/root/bots` siap dipakai bot.

## Features

- Ubuntu 24.04 base
- Root login enabled
- Mandatory `ROOT_PASSWORD`
- Optional `HOSTNAME`, secondary user, `AUTHORIZED_KEYS`
- **Node.js LTS** (NodeSource `setup_lts.x`)
- **npm latest** + **PM2** global
- Folder `/root/bots` auto-created
- `unzip`, `wget`, `curl`, `git` siap download SC
- Welcome banner dengan tips bot

## Quick Start (Railway)

1. Deploy repo / template
2. Set `ROOT_PASSWORD` (wajib)
3. Networking → **TCP Proxy** port **22**
4. Connect:

```bash
ssh root@<domain-railway> -p <port>
```

## Environment Variables

| Variable | Required | Description |
|----------|----------|-------------|
| `ROOT_PASSWORD` | **Yes** | Root password |
| `HOSTNAME` | No | Custom hostname |
| `SSH_USERNAME` | No | Secondary user |
| `SSH_PASSWORD` | No | Password secondary user |
| `AUTHORIZED_KEYS` | No | SSH public key(s) |

## Bot workflow (setelah SSH)

### 1. Buat folder bot
```bash
mkdir -p /root/bots/nama_bot && cd /root/bots/nama_bot
```

### 2. Download SC dari Catbox
```bash
apt update && apt install -y unzip
wget "LINK_CATBOX" -O file.zip
unzip file.zip
rm file.zip
```

### 3. Install & jalanin
```bash
npm install
pm2 start npm --name "nama-bot" -- start
pm2 save
```

### 4. Perintah PM2 sehari-hari
```bash
pm2 start npm --name "nama-bot" -- start   # run
pm2 stop nama-bot                          # stop
pm2 restart nama-bot                       # restart
pm2 logs nama-bot                          # lihat log
pm2 list                                   # list proses
pm2 delete all                             # hapus semua proses
```

## Included tools

`node` · `npm` · `pm2` · `git` · `curl` · `wget` · `unzip` · `vim` · `nano` · `htop` · `tmux` · `neofetch` · `sudo`

## Notes

- Container, bukan VPS beneran — data hilang saat redeploy (pakai Volume kalau perlu).
- Workspace Railway yang kena restrict / "suspicious activity" harus upgrade plan atau hubungi support Railway — itu di sisi akun, bukan image.

## Links

- Main: [t.me/Rafzbotz](https://t.me/Rafzbotz)
- Channel: [t.me/RafzHost](https://t.me/RafzHost)

---

<p align="center">
  © RafzHost · Built for Railway
</p>
