#!/bin/bash
set -e
cd "$(dirname "$0")/.."

test -s backups/flaskr.sqlite
docker compose stop nginx app

docker compose run --rm --no-deps -T app \
    sh -c 'cat > /app/instance/flaskr.sqlite' \
    < backups/flaskr.sqlite

docker compose up -d
echo "Restauration terminee"
