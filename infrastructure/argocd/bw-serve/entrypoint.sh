#!/usr/bin/env bash
set -e pipefail

if [[ -n "$BW_DOMAIN" ]]; then
  bw config server "$BW_DOMAIN"
fi

bw login "$BW_EMAIL" "$BW_PASSWORD" --apikey

bw serve --hostname all &
BW_SERVE_PID=$!
echo "\`bw serve\` pid: $BW_SERVE_PID"

while ! curl -sX POST -H "Content-Type: application/json" -d "$(jq -nc --arg password "$BW_PASSWORD" '{password: $password}')" http://localhost:8087/unlock >/dev/null; do
  sleep 1
done
echo "Vault unlocked!"

echo "Server can be reached at: http://localhost:8087/status"
sleep infinity
