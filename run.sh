#!/bin/sh
cat > /tmp/config.json <<EOF
{"log":{"level":"info"},"inbounds":[{"type":"vless","listen":"0.0.0.0","listen_port":${PORT:-8080},"users":[{"uuid":"${UUID}"}],"transport":{"type":"ws","path":"/ws"}}],"outbounds":[{"type":"direct"}]}
EOF
exec sing-box run -c /tmp/config.json
