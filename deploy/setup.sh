#!/bin/sh
# One-time setup of a relay host, run as a sudoer with deploy/ copied over:
#   sh setup.sh <public-ip> <hostname>
# The hostname must already resolve to the public IP, and TCP 80 be open: it
# gets a Let's Encrypt certificate for the secure WebSockets browsers dial.
# Installs Docker, certbot, the compose file, the environment and the deploy
# command. The CI deploy key goes in ~/.ssh/authorized_keys as
#   command="/usr/local/sbin/kage-deploy",restrict ssh-ed25519 …
set -eu
ip=${1:?usage: setup.sh <public-ip> <hostname>}
host=${2:?usage: setup.sh <public-ip> <hostname>}
here=$(dirname "$0")

sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq docker.io docker-compose-v2 certbot
sudo systemctl enable --now docker

id kage >/dev/null 2>&1 || sudo useradd --system --home /var/lib/kage --shell /usr/sbin/nologin kage
sudo install -d -o kage -g kage -m 700 /var/lib/kage
sudo install -d -m 755 /opt/kage
sudo install -m 644 "$here/compose.yaml" /opt/kage/compose.yaml
sudo install -m 755 "$here/kage-deploy" /usr/local/sbin/kage-deploy

sudo install -D -m 755 "$here/certbot-deploy-hook" /etc/letsencrypt/renewal-hooks/deploy/kage-relay
sudo certbot certonly --standalone --non-interactive --agree-tos \
  --register-unsafely-without-email -d "$host"
# certbot runs deploy hooks on renewals only.
sudo RENEWED_LINEAGE="/etc/letsencrypt/live/$host" /etc/letsencrypt/renewal-hooks/deploy/kage-relay

[ -f /opt/kage/.env ] || sudo tee /opt/kage/.env >/dev/null <<ENV
KAGE_TAG=none
KAGE_UID=$(id -u kage)
KAGE_GID=$(id -g kage)
PUBLIC_IP=$ip
PUBLIC_HOST=$host
KAGE_CHAIN_RPC=https://rpc.testnet.soniclabs.com
KAGE_CONTRACT=0xDef8fcc55e816997aDF30a0c2521C2E5876Ad342
# 0.001 S a message
KAGE_PRICE=1000000000000000
ENV
sudo chmod 600 /opt/kage/.env
echo "ready: open TCP 4101-4102, 4104 and UDP 4101, 4103 to the world, then deploy"
