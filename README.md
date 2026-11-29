# Exchange infrastructure lab

A deliberately small infrastructure exercise, not a trading engine. PostgreSQL represents durable order storage and Redis represents disposable cached state. No real funds, credentials or exchange APIs are involved.

    docker compose up -d --wait
    docker compose exec -T postgres psql -U lab -d lab -c "SELECT * FROM orders;"
    docker compose exec -T redis redis-cli ping

Run the recovery test on a Linux host with Compose:

    bash scripts/recovery.sh

The script inserts a synthetic order, restarts PostgreSQL and checks persistence; it also verifies Redis connectivity after restart. The services are not exposed to the host network. The database password is a lab-only default, not suitable for production. This stack has no replication, failover, encryption or real matching engine. Restart recovery is not high availability.

Cleanup: docker compose down. Add -v only to intentionally erase the lab database.
