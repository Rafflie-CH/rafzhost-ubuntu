#!/bin/bash
# ============================================================
# RafzHost — SSH Entrypoint (never crash)
# Telegram: t.me/Rafzbotz | t.me/RafzHost
# ============================================================

set -u

echo "[RafzHost] boot..."

# ---------- ROOT PASSWORD ----------
# If missing, generate random so container ALWAYS stays up (health)
if [ -z "${ROOT_PASSWORD:-}" ]; then
  ROOT_PASSWORD="$(head -c 24 /dev/urandom | base64 | tr -dc 'A-Za-z0-9' | head -c 16)"
  echo "=============================================="
  echo "[RafzHost] ROOT_PASSWORD was empty."
  echo "[RafzHost] Generated temporary password:"
  echo "[RafzHost]   ${ROOT_PASSWORD}"
  echo "[RafzHost] Set ROOT_PASSWORD in Variables to fix."
  echo "=============================================="
fi
echo "root:${ROOT_PASSWORD}" | chpasswd
echo "[RafzHost] root password applied"

# ---------- HOSTNAME (OPTIONAL) ----------
if [ -n "${HOSTNAME:-}" ]; then
  echo "${HOSTNAME}" > /etc/hostname
  hostname "${HOSTNAME}" 2>/dev/null || true
  echo "[RafzHost] hostname -> ${HOSTNAME}"
fi

# ---------- OPTIONAL SECONDARY USER ----------
if [ -n "${SSH_USERNAME:-}" ] && [ -n "${SSH_PASSWORD:-}" ]; then
  if id "${SSH_USERNAME}" &>/dev/null; then
    echo "${SSH_USERNAME}:${SSH_PASSWORD}" | chpasswd
    echo "[RafzHost] user ${SSH_USERNAME} password updated"
  else
    useradd -m -s /bin/bash "${SSH_USERNAME}" 2>/dev/null || true
    echo "${SSH_USERNAME}:${SSH_PASSWORD}" | chpasswd
    usermod -aG sudo "${SSH_USERNAME}" 2>/dev/null || true
    echo "${SSH_USERNAME} ALL=(ALL) NOPASSWD:ALL" > "/etc/sudoers.d/${SSH_USERNAME}" 2>/dev/null || true
    chmod 440 "/etc/sudoers.d/${SSH_USERNAME}" 2>/dev/null || true
    echo "[RafzHost] user ${SSH_USERNAME} created"
  fi
fi

# ---------- AUTHORIZED KEYS (OPTIONAL) ----------
if [ -n "${AUTHORIZED_KEYS:-}" ]; then
  mkdir -p /root/.ssh
  printf '%s\n' "${AUTHORIZED_KEYS}" > /root/.ssh/authorized_keys
  chmod 700 /root/.ssh
  chmod 600 /root/.ssh/authorized_keys
  echo "[RafzHost] authorized_keys installed"
fi

mkdir -p /root/bots /run/sshd
ssh-keygen -A 2>/dev/null || true

echo "[RafzHost] starting sshd on :22"
# Never exit: if sshd dies, restart it
while true; do
  /usr/sbin/sshd -D -e || true
  echo "[RafzHost] sshd exited, restarting in 2s..."
  sleep 2
done
