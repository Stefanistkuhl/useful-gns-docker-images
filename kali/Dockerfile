FROM gns3/kalilinux

RUN apt-get update && apt-get install -y \
	iproute2 \
	net-tools \
	iputils-ping \
	fish \
	curl \
	wget \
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
	isc-dhcp-client \
	hping3

COPY ../shared/config.fish /root/.config/fish/config.fish
COPY ../shared/starship.toml /root/.config/starship.toml
RUN curl -sS https://starship.rs/install.sh | sh -s -- --yes

CMD ["fish"]
