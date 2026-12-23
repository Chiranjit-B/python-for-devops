#!/usr/bin/env bash
set -e

# --- 1. Project scaffolding -------------------------------------------
touch requirements.txt Dockerfile Makefile
mkdir -p mylib
touch mylib/__init__.py mylib/logic.py

# --- 2. Virtual environment ------------------------------------------
if [ ! -d ".venv" ]; then
  python -m venv .venv
fi

# Activate inside this script so `pip`/`python` resolve to the venv.
# NOTE: this activation is NOT visible in your interactive shell after
# the script exits — you must `source .venv/bin/activate` yourself when
# you want to work.
# shellcheck disable=SC1091
source .venv/bin/activate

# --- 3. Install dependencies (fill in your requirements.txt first) ---
if [ -s requirements.txt ]; then
  pip install --upgrade pip
  pip install -r requirements.txt
fi

echo "Done. Next:  source .venv/bin/activate"