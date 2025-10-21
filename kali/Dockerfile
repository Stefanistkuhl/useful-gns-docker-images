FROM gns3/kalilinux

RUN apt-get update && apt-get install -y \
	iproute2 \
	net-tools \
	iputils-ping \
	fish \
	curl \
	wget \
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
	gping \
	mtr \
	socat \
	mtools \
	host \
	udhcpc

COPY config.fish /root/.config/fish/config.fish

CMD ["fish"]
