#!/bin/bash
# Start Java backend (listens on port 8003 inside container)
# Read passwords from Docker secret files, fall back to env vars for backwards compatibility
DB_PASS=$(cat /run/secrets/mysql_password 2>/dev/null || echo "${SPRING_DATASOURCE_DRUID_PASSWORD}")
REDIS_PASS=$(cat /run/secrets/redis_password 2>/dev/null || echo "${SPRING_DATA_REDIS_PASSWORD}")

java -jar /app/xiaozhi-esp32-api.jar \
  --server.port=8003 \
  --spring.datasource.druid.url="${SPRING_DATASOURCE_DRUID_URL}" \
  --spring.datasource.druid.username="${SPRING_DATASOURCE_DRUID_USERNAME}" \
  --spring.datasource.druid.password="${DB_PASS}" \
  --spring.data.redis.host="${SPRING_DATA_REDIS_HOST}" \
  --spring.data.redis.password="${REDIS_PASS}" \
  --spring.data.redis.port="${SPRING_DATA_REDIS_PORT}" &

# Start Nginx (foreground to keep container alive)
nginx -g 'daemon off;'