# hãy chạy lệnh chmod +x scripts/init-all.sh(Linux, Mac, Windows (Git Bash)) để cấp quyền thực thi cho tập tin này

#!/bin/bash
echo "Khởi động Docker Compose..."
docker-compose up -d

echo "Chờ container sẵn sàng..."
sleep 10

echo "Cấu hình Config Server..."
docker exec -i configsvr1 mongosh < ./init/init-configsvr.js
sleep 5

echo "Cấu hình Shard 1 Replica Set..."
docker exec -i shard1a mongosh < ./init/init-shard1.js
sleep 5

echo "Cấu hình Shard 2 Replica Set..."
docker exec -i shard2a mongosh < ./init/init-shard2.js
sleep 5

echo "Thêm Shard vào Router (mongos)..."
docker exec -i mongos-router mongosh < ./init/init-router.js

echo "Hoàn tất triển khai Sharded Cluster!"
