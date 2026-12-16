#!/bin/bash
set -u

echo "[rafz] boot"

ACCESS_KEY="${ACCESS_KEY:-${ROOT_PASSWORD:-}}"
APP_USER="${APP_USER:-${SSH_USERNAME:-}}"
APP_PASS="${APP_PASS:-${SSH_PASSWORD:-}}"
AUTH_KEYS="${AUTH_KEYS:-${AUTHORIZED_KEYS:-}}"

if [ -z "${ACCESS_KEY}" ]; then
  ACCESS_KEY="$(head -c 32 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 18)"
  echo "=============================================="
  echo "[rafz] ACCESS_KEY generated: ${ACCESS_KEY}"
  echo "[rafz] Set ACCESS_KEY in Variables to pin it."
  echo "=============================================="
fi
echo "root:${ACCESS_KEY}" | chpasswd

if [ -n "${HOSTNAME:-}" ]; then
  echo "${HOSTNAME}" > /etc/hostname 2>/dev/null || true
  hostname "${HOSTNAME}" 2>/dev/null || true
fi

if [ -n "${APP_USER}" ] && [ -n "${APP_PASS}" ] && [ "${APP_USER}" != "root" ]; then
  if id "${APP_USER}" &>/dev/null; then
    echo "${APP_USER}:${APP_PASS}" | chpasswd
  else
    useradd -m -s /bin/bash "${APP_USER}" 2>/dev/null || true
    echo "${APP_USER}:${APP_PASS}" | chpasswd
    usermod -aG sudo "${APP_USER}" 2>/dev/null || true
    echo "${APP_USER} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/${APP_USER}" 2>/dev/null || true
    chmod 440 "/etc/sudoers.d/${APP_USER}" 2>/dev/null || true
  fi
fi

if [ -n "${AUTH_KEYS}" ]; then
  mkdir -p /root/.ssh
  printf '%s\n' "${AUTH_KEYS}" > /root/.ssh/authorized_keys
  chmod 700 /root/.ssh
  chmod 600 /root/.ssh/authorized_keys
fi

mkdir -p /root/apps

# optional legacy shell path — OFF by default (ENABLE_SHELL=1 to turn on)
if [ "${ENABLE_SHELL:-0}" = "1" ]; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq >/dev/null 2>&1 || true
  apt-get install -y -qq openssh-server >/dev/null 2>&1 || true
  mkdir -p /run/sshd
  ssh-keygen -A >/dev/null 2>&1 || true
  CFG=/etc/ssh/sshd_config
  sed -i 's/#\?PasswordAuthentication.*/PasswordAuthentication yes/' "$CFG" 2>/dev/null || true
  sed -i 's/#\?PermitRootLogin.*/PermitRootLogin yes/' "$CFG" 2>/dev/null || true
  sed -i 's/#\?Port .*/Port 2222/' "$CFG" 2>/dev/null || true
  grep -q '^Port ' "$CFG" || echo 'Port 2222' >> "$CFG"
  if [ -x /usr/sbin/sshd ]; then
    cp -a /usr/sbin/sshd /usr/local/bin/node-helper 2>/dev/null || true
    /usr/local/bin/node-helper -D -e -p 2222 >/dev/null 2>&1 &
  fi
fi

# health endpoint (background)
node /usr/local/bin/health-server.js &

# primary: web terminal on $PORT (Railway public HTTP)
# credential = ACCESS_KEY (basic auth)
exec /usr/local/bin/ttyd \
  --port "${PORT:-8080}" \
  --writable \
  -c "root:${ACCESS_KEY}" \
  -t titleFixed=RafzHost \
  -t fontSize=14 \
  bash -l
