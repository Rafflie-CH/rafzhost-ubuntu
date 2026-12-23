# Deploy and Host RafzHost Ubuntu SSH on Railway

Ultra-light **Ubuntu 24.04 Terminal server** for Railway. Root access, Node.js 22 + PM2, neofetch. Fast deploy, minimal image.

![RafzHost](https://img101.pixhost.cc/images/77/546441106_skyzopedia.jpg)

## About Hosting RafzHost Ubuntu SSH

Clean Ubuntu 24.04, root login, optional secondary user, Node.js LTS, PM2 and neofetch. Ideal for bots, scripts, or a lightweight remote shell on Railway.

## Common Use Cases

- For bots and automation
- Node.js apps managed with PM2
- Temporary cloud shell / dev environment

## Dependencies for RafzHost Ubuntu SSH

- Set `ROOT_PASSWORD` (required)
- After deploy, open **TCP Proxy on port 22** (add manually in Networking)
- Optional: `HOSTNAME`, `SSH_USERNAME` + `SSH_PASSWORD`, `AUTHORIZED_KEYS`

### Deployment Dependencies

Ensure your Railway workspace has sufficient credits. In the service Networking tab, add a TCP proxy on port **22**.

### Implementation Details

```bash
ssh root@<tcp-host> -p <tcp-port>
pm2 list
neofetch
```

## Why Deploy RafzHost Ubuntu SSH on Railway?

Railway is a singular platform to deploy your infrastructure stack. Railway will host your infrastructure so you do not have to deal with configuration, while allowing you to vertically and horizontally scale it.

By deploying RafzHost Ubuntu SSH on Railway, you are one step closer to supporting a complete full-stack application with minimal burden.

Telegram: t.me/Rafzbotz · t.me/RafzHost  
© RafzHost
