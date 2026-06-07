#!/usr/bin/env bash
# Run CodeGuard backend + frontend together (opens two processes)
set -euo pipefail

BACKEND_DIR="$(cd "$(dirname "$0")/codeguard-backend" && pwd)"
FRONTEND_DIR="$(cd "$(dirname "$0")/../finsight-frontend/codeguard-frontend" && pwd)"

echo "Starting CodeGuard stack..."
echo "  Backend:  $BACKEND_DIR"
echo "  Frontend: $FRONTEND_DIR"
echo ""

chmod +x "$BACKEND_DIR/start-local.sh" "$FRONTEND_DIR/start-local.sh"

# Start backend in background
"$BACKEND_DIR/start-local.sh" &
BACKEND_PID=$!

cleanup() {
  kill "$BACKEND_PID" 2>/dev/null || true
}
trap cleanup EXIT INT TERM

# Wait for API to be ready
for i in $(seq 1 30); do
  if curl -sf http://localhost:4000/api/health >/dev/null 2>&1; then
    echo "Backend ready at http://localhost:4000"
    break
  fi
  sleep 1
done

echo "Starting frontend..."
cd "$FRONTEND_DIR"
exec ./start-local.sh
