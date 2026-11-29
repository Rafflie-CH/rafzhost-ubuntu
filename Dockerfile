# ============================================================
# RafzHost — Lightweight Railway Ubuntu SSH
# Ubuntu 24.04 + SSH + Node LTS + PM2
# Telegram: t.me/Rafzbotz | t.me/RafzHost
# ============================================================

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    TERM=xterm-256color

RUN userdel -r ubuntu 2>/dev/null || true

# Resilient apt config
RUN sed -i 's/^Components: .*/Components: main restricted universe multiverse/' /etc/apt/sources.list.d/ubuntu.sources 2>/dev/null || true \
    && printf 'Acquire::Retries "5";\nAcquire::http::Timeout "30";\nAcquire::https::Timeout "30";\n' > /etc/apt/apt.conf.d/80-retries

# All system packages in one layer with retry loop
RUN set -eux; \
    for i in 1 2 3; do \
      apt-get update -y && break || sleep 5; \
    done; \
    apt-get install -y --no-install-recommends \
      ca-certificates curl wget gnupg locales \
      openssh-server sudo \
      git vim nano unzip \
      net-tools iputils-ping \
      htop tmux \
    || apt-get install -y --no-install-recommends \
      ca-certificates curl wget gnupg locales \
      openssh-server sudo \
      git vim nano unzip \
      net-tools iputils-ping; \
    apt-get install -y --no-install-recommends neofetch || true; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# SSH hard-config
RUN mkdir -p /run/sshd /root/.ssh /root/bots \
    && chmod 755 /run/sshd \
    && ssh-keygen -A \
    && sed -i 's/#\?PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config \
    && sed -i 's/#\?PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' /etc/ssh/sshd_config \
    && grep -q '^PasswordAuthentication' /etc/ssh/sshd_config || echo 'PasswordAuthentication yes' >> /etc/ssh/sshd_config \
    && grep -q '^PermitRootLogin' /etc/ssh/sshd_config || echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config \
    && locale-gen en_US.UTF-8

# Node.js LTS + npm latest + pm2 (retry-friendly)
RUN set -eux; \
    curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -; \
    apt-get install -y --no-install-recommends nodejs; \
    npm install -g npm@latest pm2; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    node -v; npm -v; pm2 -v; \
    echo "SETUP SELESAI"

COPY rafz-welcome.sh /etc/profile.d/rafz-welcome.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /etc/profile.d/rafz-welcome.sh /usr/local/bin/entrypoint.sh

EXPOSE 22
CMD ["/usr/local/bin/entrypoint.sh"]
