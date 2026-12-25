#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
mkdir -p assets/web

cp -f index.html assets/web/index.html
cp -f three.min.js assets/web/three.min.js

echo "Synced index.html + three.min.js -> assets/web/"