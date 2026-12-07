#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

PYTHON="${PYTHON:-python3}"
if command -v uv >/dev/null 2>&1; then
  echo "Setting up .venv with uv..."
  uv venv --python 3.12 .venv
  uv pip install --python .venv/bin/python -r requirements.txt
else
  echo "Setting up .venv with $PYTHON..."
  "$PYTHON" -m venv .venv
  .venv/bin/python -m pip install --upgrade pip
  .venv/bin/python -m pip install -r requirements.txt
fi

echo "Installing headless Chromium for PDF rendering & fallback browser..."
.venv/bin/playwright install chromium
echo "Done. Start JobHunt with ./run.sh (start the Unbrowse app first for routes & password manager vault)."
