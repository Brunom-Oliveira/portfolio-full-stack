#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/var/www/portfolio_app"
SITE_DIR="/var/www/portfolio_site"
BRANCH="${1:-main}"

echo "[deploy] Updating source in ${APP_DIR} (branch: ${BRANCH})"
cd "$APP_DIR"
git fetch --all --prune
git checkout "$BRANCH"
git pull origin "$BRANCH"

echo "[deploy] Installing dependencies"
npm ci

echo "[deploy] Building app"
npm run build

echo "[deploy] Publishing dist to ${SITE_DIR}"
sudo mkdir -p "$SITE_DIR"
sudo rsync -a --delete "$APP_DIR/dist/" "$SITE_DIR/"

echo "[deploy] Reloading nginx"
sudo nginx -t
sudo systemctl reload nginx

echo "[deploy] Done"
