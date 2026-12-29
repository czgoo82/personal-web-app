#!/bin/sh
set -eu
: "${UUID:?UUID env required}"
WS_PATH="${WS_PATH:-/ws}"
PORT="${PORT:-8080}"
cat > /tmp/config.json <<JSON
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": ${PORT},
    "protocol": "vless",
    "settings": {
      "clients": [{"id": "${UUID}"}],
      "decryption": "none"
    },
    "streamSettings": {
      "network": "ws",
      "wsSettings": {"path": "${WS_PATH}"}
    }
  }],
  "outbounds": [{"protocol": "freedom", "tag": "direct"}]
}
JSON
exec /usr/local/bin/xray run -c /tmp/config.json
