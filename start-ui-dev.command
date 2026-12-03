#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

# Bo sung PATH pho bien tren macOS (Apple Silicon, Intel, Laravel Herd, nvm)
export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/Library/Application Support/Herd/bin:$PATH"
if [ -s "$HOME/.nvm/nvm.sh" ]; then
  # shellcheck disable=SC1091
  . "$HOME/.nvm/nvm.sh" >/dev/null 2>&1 || true
fi

echo "=================================================="
echo "  SIS - Khoi chay moi truong test-UI (macOS)"
echo "=================================================="
echo ""

if ! command -v php >/dev/null 2>&1; then
  echo "[LOI] Khong tim thay PHP. Hay cai PHP 8.4 (brew install php) hoac Laravel Herd."
  read -r -p "Nhan Enter de dong..."
  exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "[LOI] Khong tim thay Node.js / npm. Hay cai Node.js LTS (brew install node)."
  read -r -p "Nhan Enter de dong..."
  exit 1
fi

if [ ! -d "$ROOT/backend/vendor" ]; then
  echo "[LOI] Chua co thu muc backend/vendor. Hay chay 'composer install' trong thu muc backend."
  read -r -p "Nhan Enter de dong..."
  exit 1
fi

if [ ! -d "$ROOT/frontend/node_modules" ]; then
  echo "[LOI] Chua co thu muc frontend/node_modules. Hay chay 'npm install' trong thu muc frontend."
  read -r -p "Nhan Enter de dong..."
  exit 1
fi

if [ ! -f "$ROOT/backend/.env" ]; then
  echo "[LOI] Chua co file backend/.env."
  echo "Hay copy backend/.env.example thanh backend/.env roi chay:"
  echo "  php artisan key:generate"
  echo "  php artisan migrate --seed"
  read -r -p "Nhan Enter de dong..."
  exit 1
fi

BACKEND_PID=""
cleanup() {
  if [ -n "$BACKEND_PID" ] && kill -0 "$BACKEND_PID" 2>/dev/null; then
    echo ""
    echo "Dang tat Backend Laravel..."
    kill "$BACKEND_PID" 2>/dev/null || true
  fi
}
trap cleanup EXIT INT TERM

echo "[1/2] Dang bat Backend Laravel tai http://127.0.0.1:8081 ..."
(
  cd "$ROOT/backend"
  php artisan serve --host=127.0.0.1 --port=8081
) &
BACKEND_PID=$!

echo "[2/2] Dang bat Frontend Vite tai http://localhost:5173 ..."
(
  sleep 3
  open "http://localhost:5173" >/dev/null 2>&1 || true
) &

cd "$ROOT/frontend"
npm run dev
