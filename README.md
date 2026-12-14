# RafzHost · Node Runtime

Lightweight Ubuntu 24.04 base with Node.js LTS + PM2 for running long-lived Node processes.

Telegram: [t.me/Rafzbotz](https://t.me/Rafzbotz) · [t.me/RafzHost](https://t.me/RafzHost)

## What it does

- Node.js LTS + npm + PM2 ready out of the box
- HTTP health endpoint on `/health` (port 8080)
- Persistent process management via PM2
- Working directory at `/root/apps`
- Optional maintenance access for managing processes

## Variables

| Name | Required | Notes |
|------|----------|--------|
| `ROOT_PASSWORD` | **Yes** | Access credential |
| `HOSTNAME` | No | Custom hostname |
| `SSH_USERNAME` | No | Secondary user (not `root`) |
| `SSH_PASSWORD` | No | Password for secondary user |
| `AUTHORIZED_KEYS` | No | Public key(s) |

## Quick start

1. Set `ROOT_PASSWORD` in Variables
2. Deploy
3. Open the generated domain → `/health` should return `ok`
4. Use the access credential to manage processes

## Running apps

```bash
mkdir -p /root/apps/myapp && cd /root/apps/myapp
# put your code here
npm install
pm2 start npm --name "myapp" -- start
pm2 logs myapp
pm2 save
```

## License

MIT · RafzHost
