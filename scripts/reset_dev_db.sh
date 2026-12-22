#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

set -a
source local_deploy/.env
set +a

source tychos_skyfield/.venv/bin/activate

export DATABASE_URL=postgres://tychos:tychos@localhost:5432/tychos_research_redesign
export PYTHONPATH=tychos_skyfield:tests:.

echo "=== Resetting dev DB ==="
psql "$DATABASE_URL" -c "DROP SCHEMA IF EXISTS public CASCADE; CREATE SCHEMA public;" 2>/dev/null

echo "=== Running init_db ==="
python -c "from server.db import init_db; init_db()"

echo "=== Done ==="
