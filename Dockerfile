# ============================================================
# RafzHost — Lightweight Railway Ubuntu SSH
# Ubuntu 24.04 + SSH + Node LTS + PM2 ready for bots
# Telegram: t.me/Rafzbotz | t.me/RafzHost
# ============================================================

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8
ENV TERM=xterm-256color

# Remove default ubuntu user so UID 1000 is free
RUN userdel -r ubuntu 2>/dev/null || true

# Enable universe + resilient apt (Railway network sometimes flakes)
RUN sed -i 's/^Components: .*/Components: main restricted universe multiverse/' /etc/apt/sources.list.d/ubuntu.sources 2>/dev/null || true \
    && printf 'Acquire::Retries "5";\nAcquire::http::Timeout "30";\nAcquire::https::Timeout "30";\n' > /etc/apt/apt.conf.d/80-retries

# Base system + SSH
RUN apt-get update -y \
    && apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        wget \
        gnupg \
        locales \
        openssh-server \
        sudo \
        git \
        vim \
        nano \
        unzip \
        net-tools \
        iputils-ping \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Optional tools (non-fatal if universe is flaky)
RUN apt-get update -y \
    && apt-get install -y --no-install-recommends htop tmux neofetch \
    || apt-get install -y --no-install-recommends htop tmux \
    || true \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# SSH config
RUN mkdir -p /run/sshd \
    && chmod 755 /run/sshd \
    && ssh-keygen -A \
    && echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config \
    && echo "PermitRootLogin yes" >> /etc/ssh/sshd_config \
    && echo "PubkeyAuthentication yes" >> /etc/ssh/sshd_config \
    && sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && locale-gen en_US.UTF-8

# Node.js LTS (NodeSource) + npm + pm2 + bots folder
# setup command (build-time):
# export DEBIAN_FRONTEND=noninteractive && apt-get update -y && apt-get install -y curl git
# && curl -fsSL https://deb.nodesource.com/setup_lts.x | bash -
# && apt-get install -y nodejs && npm install -g pm2 && mkdir -p /root/bots
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y --no-install-recommends nodejs \
    && npm install -g npm@latest pm2 \
    && mkdir -p /root/bots \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* \
    && node -v && npm -v && pm2 -v \
    && echo "SETUP SELESAI"

# Welcome banner + entrypoint
COPY rafz-welcome.sh /etc/profile.d/rafz-welcome.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /etc/profile.d/rafz-welcome.sh /usr/local/bin/entrypoint.sh

EXPOSE 22

CMD ["/usr/local/bin/entrypoint.sh"]
