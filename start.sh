#!/bin/sh
PORT="${PORT:-8080}"
sed -i "s/__PORT__/$PORT/" config.json
echo "starting xray on port $PORT"
exec ./xray run -c config.json
