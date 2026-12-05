#!/bin/sh
set -eu
: "${UUID:?set UUID}"
: "${WS_PATH:?set WS_PATH}"
PORT="${PORT:-10000}"
cat > /tmp/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [ {
    "listen": "0.0.0.0",
    "port": ${PORT},
    "protocol": "vless",
    "settings": { "clients": [ { "id": "${UUID}" } ], "decryption": "none" },
    "streamSettings": { "network": "ws", "wsSettings": { "path": "${WS_PATH}" } }
  } ],
  "outbounds": [ { "protocol": "freedom", "settings": { "domainStrategy": "UseIPv4" } } ]
}
EOF
exec /usr/local/bin/xray run -config /tmp/config.json
