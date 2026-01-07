#!/bin/bash
set -e

if [ ! -f "/etc/ssl/certs/selfsigned.key" ]; then
    echo "Generating self-signed SSL key and certificate..."
    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout /etc/ssl/certs/selfsigned.key \
        -out /etc/ssl/certs/selfsigned.crt \
        -subj "/C=AT/ST=Vienna/L=Vienna/O=GNS3/OU=GNS3/CN=gns3.local"
    echo "Key generation complete."
fi


if [ "$1" = "all" ]; then
    echo "Starting SSH Server..."
    /usr/sbin/sshd -D -e &

    echo "Starting Caddy Web Server..."
    caddy run --config /etc/caddy/Caddyfile &

    echo "Container running in daemon mode (tail -f /dev/null)."
    exec tail -f /dev/null

elif [ "$1" = "ssh" ]; then
    echo "Starting SSH Server (Foreground)."
    exec /usr/sbin/sshd -D -e

elif [ "$1" = "caddy" ]; then
    echo "Starting Caddy Web Server (Foreground)."
    exec caddy run --config /etc/caddy/Caddyfile


else
    exec "$@"
fi
