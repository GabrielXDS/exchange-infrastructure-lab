#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
docker compose up -d --wait --wait-timeout 120
sql() { docker compose exec -T postgres psql -v ON_ERROR_STOP=1 -U lab -d lab "$@"; }
sql -c "INSERT INTO orders(id,symbol,quantity) VALUES ('synthetic-1','DEMO',1) ON CONFLICT DO NOTHING;"
docker compose restart postgres redis
docker compose up -d --wait --wait-timeout 120
test "$(sql -Atc "SELECT count(*) FROM orders WHERE id='synthetic-1';")" = 1
test "$(docker compose exec -T redis redis-cli ping | tr -d '\r')" = PONG
echo "Persistence and connectivity checks passed."
