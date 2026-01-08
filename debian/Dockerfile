FROM debian:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    iproute2 \
    net-tools \
    iputils-ping \
    curl \
    wget \
    fish \
    starship \
    vim \
    neovim \
    nano \
    zoxide \
    fzf \
    eza \
    jq \
    ripgrep \
    tmux \
    iperf3 \
    traceroute \
    mtr \
    socat \
    dnsutils \
    openssl \
    tcpdump \
    openssh-client \
    openssh-server \
    caddy \
    nginx \
    dnsmasq \
    udhcpc \
    isc-dhcp-client \
    keepalived \
    hping3 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN ssh-keygen -A \
    && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && echo 'root:root' | chpasswd

RUN mkdir -p /var/www/html
RUN echo '<h1>:3</h1>' > /var/www/html/index.html

COPY config.fish /root/.config/fish/config.fish
COPY Caddyfile /etc/caddy/Caddyfile

COPY start_services.sh /usr/local/bin/start_services.sh
RUN chmod +x /usr/local/bin/start_services.sh

COPY starship.toml /root/.config/starship.toml

WORKDIR /root

EXPOSE 22 80 443

CMD ["fish"]
