FROM alpine:latest

RUN echo "https://dl-cdn.alpinelinux.org/alpine/v3.22/community" >> /etc/apk/repositories && \
	apk add --no-cache \
	iproute2 \
	net-tools \
	iputils \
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
	bind-tools \
	openssl \
	tcpdump \
	openssh \
	openssh-client \
	caddy \
	nginx \
	dnsmasq \
	keepalived

RUN echo "https://dl-cdn.alpinelinux.org/alpine/edge/testing" >> /etc/apk/repositories && \
	apk add --no-cache \
	hping3

COPY ../shared/config.fish /root/.config/fish/config.fish
COPY ../shared/starship.toml /root/.config/starship.toml

CMD ["fish"]
