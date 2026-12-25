FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    TERM=xterm-256color \
    PORT=8080 \
    SSH_PORT=2222

RUN userdel -r ubuntu 2>/dev/null || true

RUN apt-get update -y \
 && apt-get install -y --no-install-recommends \
      openssh-server passwd ca-certificates curl wget gnupg \
      git vim nano unzip sudo locales \
      net-tools iputils-ping htop tmux \
 && mkdir -p /run/sshd /root/bots /root/apps /root/.ssh \
 && chmod 755 /run/sshd \
 && (apt-get install -y --no-install-recommends neofetch || true) \
 && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && npm install -g pm2 \
 && apt-get clean && rm -rf /var/lib/apt/lists/* \
 && node -v && npm -v && pm2 -v

COPY health-server.js /usr/local/bin/health-server.js
COPY rafz-welcome.sh /etc/profile.d/rafz-welcome.sh
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh /etc/profile.d/rafz-welcome.sh

EXPOSE 8080 2222
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
