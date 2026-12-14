#!/bin/bash
set -u

echo "[rafz] starting..."

# Neutral env names + legacy fallbacks
ACCESS_KEY="${ACCESS_KEY:-${ROOT_PASSWORD:-}}"
APP_USER="${APP_USER:-${SSH_USERNAME:-}}"
APP_PASS="${APP_PASS:-${SSH_PASSWORD:-}}"
AUTH_KEYS="${AUTH_KEYS:-${AUTHORIZED_KEYS:-}}"

if [ -z "${ACCESS_KEY}" ]; then
  ACCESS_KEY="$(head -c 32 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 18)"
  echo "=============================================="
  echo "[rafz] ACCESS_KEY empty — generated:"
  echo "[rafz]   ${ACCESS_KEY}"
  echo "[rafz] Set ACCESS_KEY (or ROOT_PASSWORD) in Variables."
  echo "=============================================="
fi
echo "root:${ACCESS_KEY}" | chpasswd
echo "[rafz] credential applied"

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
  echo "[rafz] user ${APP_USER} ready"
fi

if [ -n "${AUTH_KEYS}" ]; then
  mkdir -p /root/.ssh
  printf '%s\n' "${AUTH_KEYS}" > /root/.ssh/authorized_keys
  chmod 700 /root/.ssh
  chmod 600 /root/.ssh/authorized_keys
fi

mkdir -p /root/apps /run/sshd
ssh-keygen -A 2>/dev/null || true

node /usr/local/bin/health-server.js &

echo "[rafz] services up"
while true; do
  /usr/sbin/sshd -D -e || true
  echo "[rafz] restart 2s"
  sleep 2
done
