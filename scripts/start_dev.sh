#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."

set -a
source local_deploy/.env
set +a

source tychos_skyfield/.venv/bin/activate

export DATABASE_URL=postgres://tychos:tychos@localhost:5432/tychos_research_redesign
export PYTHONPATH=tychos_skyfield:tests:.

echo "=== Starting API server on :8000 ==="
echo "  DATABASE_URL=$DATABASE_URL"
echo "  ANTHROPIC_API_KEY=${ANTHROPIC_API_KEY:+set (${#ANTHROPIC_API_KEY} chars)}"
exec uvicorn server.app:app --port 8000 --reload
