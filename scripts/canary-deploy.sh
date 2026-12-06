#!/bin/sh

set -eu

CONFIG="frontend/nginx.conf"

echo "Checking Green backend health..."

if docker exec novapay-backend-green wget -q -O /dev/null http://localhost:5000/health; then
    echo "Green backend is healthy."
    echo "Keeping Canary traffic at 90% Blue / 10% Green."
else
    echo "Green backend is unhealthy!"
    echo "Rolling back traffic to Blue..."

    cat > "$CONFIG" <<'NGINX'
upstream backend_active {
    server backend-blue:5000;
}

server {
    listen 8080;

    location / {
        root /usr/share/nginx/html;
        index index.html;
        try_files $uri $uri/ /index.html;
    }

    location /api/ {
        proxy_pass http://backend_active/;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
NGINX

    docker exec novapay-frontend-proxy nginx -t
    docker exec novapay-frontend-proxy nginx -s reload

    echo "Automatic rollback to Blue completed."
fi
