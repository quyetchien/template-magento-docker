#!/bin/bash

# Dùng: ./add-site.sh <domain> <container_name> [port]
DOMAIN=$1
CONTAINER=$2
PORT=${3:-80}  # Mặc định là 80 nếu không truyền

if [ -z "$DOMAIN" ] || [ -z "$CONTAINER" ]; then
  echo "❌ Cách dùng: ./add-site.sh <domain> <container_name> [port]"
  echo "   Ví dụ: ./add-site.sh magento246.local magento246-varnish"
  echo "         ./add-site.sh magento246-adminer.local adminer246 8080"
  exit 1
fi

# Lấy IP container
IP=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$CONTAINER")

if [ -z "$IP" ]; then
  echo "❌ Không tìm thấy container $CONTAINER"
  exit 2
fi

NGINX_CONF="/etc/nginx/sites-available/$DOMAIN"
NGINX_ENABLED="/etc/nginx/sites-enabled/$DOMAIN"

# Tạo file cấu hình
sudo tee "$NGINX_CONF" > /dev/null <<EOF
server {
    listen 80;
    server_name $DOMAIN;

    location / {
        proxy_pass http://$IP:$PORT;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;

        proxy_buffer_size 512k;
        proxy_buffers 8 512k;
        proxy_busy_buffers_size 512k;
    }
}
EOF

# Kích hoạt site
sudo ln -sf "$NGINX_CONF" "$NGINX_ENABLED"
sudo nginx -t && sudo systemctl reload nginx

echo "✅ Đã thêm domain $DOMAIN → container $CONTAINER ($IP:$PORT)"
