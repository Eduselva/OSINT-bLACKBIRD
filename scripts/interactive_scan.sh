#!/usr/bin/env bash
set -euo pipefail

# Interactive scanning helper. Prompts for comma or space separated usernames, then runs batch_scan.
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

read -rp "Enter username(s) (comma or space separated) or file path: " INPUT
INPUT=$(echo "$INPUT" | xargs)

if [ -z "$INPUT" ]; then
  echo "No input provided. Exiting."
  exit 1
fi

if [ -f "$INPUT" ]; then
  exec ./scripts/batch_scan.sh "$INPUT"
fi

# Normalize input replacing commas with spaces
INPUT=${INPUT//,/ }
set -- $INPUT
exec ./scripts/batch_scan.sh "$@"
