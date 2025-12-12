#!/usr/bin/env bash
set -euo pipefail

# Simple runner for the Blackbird OSINT tool
# Usage: ./run.sh [blackbird args]

REPO_DIR="blackbird"
REPO_URL="https://github.com/p1ngul1n0/blackbird.git"
VENV_DIR="${REPO_DIR}/.venv"

if [ ! -d "${REPO_DIR}" ]; then
  echo "Cloning Blackbird into ${REPO_DIR}..."
  git clone "${REPO_URL}" "${REPO_DIR}"
fi

cd "${REPO_DIR}"

# Create venv if it doesn't exist
if [ ! -d "${VENV_DIR}" ]; then
  echo "Creating virtual environment..."
  python3 -m venv "${VENV_DIR}"
fi

# Activate venv
source "${VENV_DIR}/bin/activate"

echo "Upgrading pip and installing requirements..."
python -m pip install --upgrade pip
pip install -r requirements.txt

if [ "$#" -eq 0 ]; then
  echo "No Blackbird arguments provided. Showing --help:"
  python blackbird.py --help
else
  # Pass all arguments to blackbird.py
  python blackbird.py "$@"
fi
