Dưới đây là bộ setup hoàn chỉnh và gọn gàng cho nhiều site Magento (magento246, magento248) sử dụng Docker + nginxproxy/nginx-proxy + domain .local.

📁 Cấu trúc thư mục đề xuất
Sao chép
Chỉnh sửa
magento-projects/
├── proxy/
│   └── docker-compose.yml         ← nginx-proxy dùng chung
├── magento246/
│   └── docker-compose.yml         ← Magento 2.4.6
├── magento248/
│   └── docker-compose.yml         ← Magento 2.4.8
🧱 Bước 1: Tạo proxy/docker-compose.yml (nội dung trong file docker-proxy.md)
Với macos dùng cách này không lỗi nhưng ubuntu thì bị lỗi nên sẽ không tạo docker proxy mà cài nginx bên ngoài và proxy ở bên ngoài bằng file bash sau :
- Cài nginx trên ubuntu
- Chạy script ./add-site.sh magento246.local magento246-varnish (magento246-varnish là tên container varnish)
- Chạy script ./add-site.sh magento246-adminer.local adminer246 8080 (adminer246 là tên container adminer)
- restart 

Domain: magento248.local, adminer248.local

Thư mục chứa source (magento248/)

🖥️ Bước 3: Thêm domain vào /etc/hosts
sudo nano /etc/hosts
Thêm:
127.0.0.1 magento246.local adminer246.local
127.0.0.1 magento248.local adminer248.local

🚀 Bước 4: Khởi động lần lượt
# Tạo mạng proxy chung (nếu chưa có)
docker network create proxy-net

# Chạy reverse proxy
cd magento-projects/proxy
docker compose up -d

# Chạy từng site
cd ../magento246
docker compose up -d

cd ../magento248
docker compose up -d
✅ Truy cập:
Site	URL
Magento 2.4.6	http://magento246.local
Adminer 2.4.6	http://adminer246.local
Magento 2.4.8	http://magento248.local
Adminer 2.4.8	http://adminer248.local