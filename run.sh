#!/usr/bin/env bash
# Run Reli from anywhere. Creates the venv on first run (or after the folder moves).
set -euo pipefail
cd "$(dirname "$0")"

if ! venv/bin/python -c "import rich, simple_term_menu" 2>/dev/null; then
  echo "Setting up venv..."
  python3 -m venv --clear venv
  venv/bin/pip install -q -r requirements.txt
fi

exec venv/bin/python run.py "$@"
