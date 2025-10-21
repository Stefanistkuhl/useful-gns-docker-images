FROM debian:latest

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
	caddy \
	nginx \
	dnsmasq \
	udhcpc \
	keepalived

COPY config.fish /root/.config/fish/config.fish

CMD ["fish"]
