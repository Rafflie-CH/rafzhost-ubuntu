#!/bin/bash
# RafzHost entrypoint — SSH + HTTP health, never crash
set -u

echo "[RafzHost] boot..."

if [ -z "${ROOT_PASSWORD:-}" ]; then
  ROOT_PASSWORD="$(head -c 32 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 18)"
  echo "=============================================="
  echo "[RafzHost] ROOT_PASSWORD empty — generated:"
  echo "[RafzHost]   ${ROOT_PASSWORD}"
  echo "[RafzHost] Set ROOT_PASSWORD in Variables."
  echo "=============================================="
fi
echo "root:${ROOT_PASSWORD}" | chpasswd
echo "[RafzHost] root password applied"

if [ -n "${HOSTNAME:-}" ]; then
  echo "${HOSTNAME}" > /etc/hostname 2>/dev/null || true
  hostname "${HOSTNAME}" 2>/dev/null || true
fi

# Secondary user (must NOT be "root")
if [ -n "${SSH_USERNAME:-}" ] && [ -n "${SSH_PASSWORD:-}" ] && [ "${SSH_USERNAME}" != "root" ]; then
  if id "${SSH_USERNAME}" &>/dev/null; then
    echo "${SSH_USERNAME}:${SSH_PASSWORD}" | chpasswd
  else
    useradd -m -s /bin/bash "${SSH_USERNAME}" 2>/dev/null || true
    echo "${SSH_USERNAME}:${SSH_PASSWORD}" | chpasswd
    usermod -aG sudo "${SSH_USERNAME}" 2>/dev/null || true
    echo "${SSH_USERNAME} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/${SSH_USERNAME}" 2>/dev/null || true
    chmod 440 "/etc/sudoers.d/${SSH_USERNAME}" 2>/dev/null || true
  fi
  echo "[RafzHost] user ${SSH_USERNAME} ready"
fi

if [ -n "${AUTHORIZED_KEYS:-}" ]; then
  mkdir -p /root/.ssh
  printf '%s\n' "${AUTHORIZED_KEYS}" > /root/.ssh/authorized_keys
  chmod 700 /root/.ssh
  chmod 600 /root/.ssh/authorized_keys
fi

mkdir -p /root/bots /run/sshd
ssh-keygen -A 2>/dev/null || true

# HTTP health (background) — Railway healthcheck / public URL
node /usr/local/bin/health-server.js &

echo "[RafzHost] starting sshd :22"
while true; do
  /usr/sbin/sshd -D -e || true
  echo "[RafzHost] sshd exited, restart 2s"
  sleep 2
done
