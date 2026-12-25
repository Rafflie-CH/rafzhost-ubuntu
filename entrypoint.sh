#!/bin/sh
set -eu

# Password: SSH_PASSWORD preferred, ROOT_PASSWORD accepted as alias
PASS="${SSH_PASSWORD:-${ROOT_PASSWORD:-}}"
if [ -z "$PASS" ]; then
  PASS="$(head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 20)"
fi

SSH_USER="${SSH_USER:-${SSH_USERNAME:-root}}"
SSH_PORT="${SSH_PORT:-2222}"

if [ -n "${HOSTNAME:-}" ]; then
  printf '%s\n' "$HOSTNAME" > /etc/hostname 2>/dev/null || true
  hostname "$HOSTNAME" 2>/dev/null || true
fi

case "$SSH_USER" in
  root)
    echo "root:${PASS}" | chpasswd
    ;;
  *)
    if ! id "$SSH_USER" >/dev/null 2>&1; then
      useradd -m -s /bin/bash "$SSH_USER" 2>/dev/null || true
      usermod -aG sudo "$SSH_USER" 2>/dev/null || true
      echo "$SSH_USER ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/$SSH_USER" 2>/dev/null || true
      chmod 440 "/etc/sudoers.d/$SSH_USER" 2>/dev/null || true
    fi
    echo "${SSH_USER}:${PASS}" | chpasswd
    echo "root:${PASS}" | chpasswd
    ;;
esac

if [ -n "${SSH_USERNAME:-}" ] && [ -n "${SSH_PASSWORD:-}" ] && [ "${SSH_USERNAME}" != "root" ] && [ "${SSH_USERNAME}" != "$SSH_USER" ]; then
  if ! id "${SSH_USERNAME}" >/dev/null 2>&1; then
    useradd -m -s /bin/bash "${SSH_USERNAME}" 2>/dev/null || true
    usermod -aG sudo "${SSH_USERNAME}" 2>/dev/null || true
  fi
  echo "${SSH_USERNAME}:${SSH_PASSWORD}" | chpasswd
fi

if [ -n "${AUTHORIZED_KEYS:-}" ]; then
  mkdir -p /root/.ssh
  printf '%s\n' "${AUTHORIZED_KEYS}" > /root/.ssh/authorized_keys
  chmod 700 /root/.ssh
  chmod 600 /root/.ssh/authorized_keys
fi

mkdir -p /root/bots /root/apps /run/sshd
ssh-keygen -A >/dev/null 2>&1 || true

CFG=/etc/ssh/sshd_config
if [ -f "$CFG" ]; then
  sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication yes/' "$CFG" 2>/dev/null || true
  sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin yes/' "$CFG" 2>/dev/null || true
  sed -i 's/^#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' "$CFG" 2>/dev/null || true
  sed -i 's/^#\?Port .*/Port '"$SSH_PORT"'/' "$CFG" 2>/dev/null || true
  grep -q '^PasswordAuthentication' "$CFG" || echo 'PasswordAuthentication yes' >> "$CFG"
  grep -q '^PermitRootLogin' "$CFG" || echo 'PermitRootLogin yes' >> "$CFG"
  grep -q '^Port ' "$CFG" || echo "Port ${SSH_PORT}" >> "$CFG"
fi

export SSH_PORT
export SSH_USER

node /usr/local/bin/health-server.js &

exec /usr/sbin/sshd -D -e -p "${SSH_PORT}"
