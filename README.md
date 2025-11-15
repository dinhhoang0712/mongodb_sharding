# MongoDB Sharded Cluster with Docker

Triển khai cụm MongoDB Sharded Cluster với 2 Shard (mỗi shard gồm 3 replica), 1 Config Server Replica Set và 1 Router (mongos).

---

## 🧩 Cấu trúc

- **Config Server Replica Set**: configsvr1, configsvr2, configsvr3
- **Shard1 Replica Set**: shard1a, shard1b, shard1c
- **Shard2 Replica Set**: shard2a, shard2b, shard2c
- **Router (mongos)**: entry point cho toàn cluster

---

## 🚀 Cách chạy

```bash
# B1. Khởi tạo các container
docker-compose up -d

# B2. Tự động cấu hình cluster
./scripts/init-all.sh

```

## Kết nối đến MongoDB

Kết nối đến Router (mongos) để tương tác với toàn bộ cluster:

```bash
docker exec -it mongos mongosh
```

Hoặc sử dụng MongoDB Compass với chuỗi kết nối:

```
mongodb://mongos:27017
```

## Thêm dữ liệu mẫu vào Sharded Cluster

Bạn có thể sử dụng script sau để thêm dữ liệu mẫu vào Sharded Cluster:

```bash

use myDatabase
db.createCollection("myCollection")


sh.enableSharding("myDatabase")


sh.shardCollection("myDatabase.myCollection", { shardKey: 1 })

sh.splitAt("myDatabase.myCollection", { shardKey: 10000 });


sh.moveChunk("myDatabase.myCollection", { shardKey: 10000 }, "shard1ReplSet");

const names = ["Alice Johnson", "Bob Smith", "Carol Williams", "David Brown", "Emma Davis"];
const jobs = ["Software Engineer", "Data Analyst", "Product Manager", "Teacher", "Doctor"];
const addresses = ["123 Main St", "456 Oak Ave", "789 Pine Rd", "101 Maple Blvd", "202 Cedar Ln"];


for (let i = 0; i < 20000; i++) {
    const name = names[i % names.length];
    const email = name.toLowerCase().replace(" ", ".") + `@example.com`;
    const age = Math.floor(Math.random() * 46) + 20;
    const salary = Math.floor(Math.random() * 90001) + 30000;
    const job = jobs[Math.floor(Math.random() * jobs.length)];
    const address = addresses[Math.floor(Math.random() * addresses.length)];

    db.myCollection.insertOne({
        shardKey: i,
        name,
        email,
        age,
        job,
        salary,
        address,
        created_at: new Date()
    });
}






sh.status();
db.myCollection.getShardDistribution();
```
