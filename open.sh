#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Error: open.sh only supports macOS (Darwin)." >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "Error: python3 is required to serve public/." >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SITE_DIR="${SCRIPT_DIR}/public"
HOST="127.0.0.1"
PORT="${PORT:-8000}"
URL="http://${HOST}:${PORT}"

python3 -m http.server "$PORT" --bind "$HOST" --directory "$SITE_DIR" &
SERVER_PID=$!

cleanup() {
  if kill -0 "$SERVER_PID" 2>/dev/null; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

for _ in {1..30}; do
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    echo "Error: failed to start Python HTTP server on ${URL}." >&2
    exit 1
  fi
  if python3 -c "import socket; socket.create_connection(('${HOST}', ${PORT}), 0.1).close()" 2>/dev/null; then
    break
  fi
  sleep 0.1
done

echo "Serving ${SITE_DIR} at ${URL} (press Ctrl+C to stop)"
open "$URL"

wait "$SERVER_PID"
