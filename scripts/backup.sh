#!/bin/bash
set -e
cd "$(dirname "$0")/.."
mkdir -p backups

docker compose exec -T app python -c '
import sqlite3
import sys
src = sqlite3.connect("/app/instance/flaskr.sqlite")
dst = sqlite3.connect(":memory:")
src.backup(dst)
sys.stdout.buffer.write(dst.serialize())
dst.close()
src.close()
' > backups/flaskr.sqlite.tmp

test -s backups/flaskr.sqlite.tmp
mv backups/flaskr.sqlite.tmp backups/flaskr.sqlite

echo "Sauvegarde terminee"
