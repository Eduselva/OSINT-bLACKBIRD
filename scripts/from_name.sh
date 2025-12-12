#!/usr/bin/env bash
set -euo pipefail

# from_name.sh "First Last" [extra args]
# Generates candidate username tokens and invokes Blackbird with --permute
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 \"Full Name\" [extra args]"
  exit 1
fi

NAME="$1"
shift || true
EXTRA_ARGS="$@"

# split name into tokens
TOKENS=($(echo "$NAME" | tr '[:upper:]' '[:lower:]' | tr -s ' ' '\n'))

if [ ${#TOKENS[@]} -lt 1 ]; then
  echo "No valid name tokens found"
  exit 1
fi

echo "Searching for permutations of: ${TOKENS[*]}"

if [ -n "$EXTRA_ARGS" ]; then
  ./run.sh --username ${TOKENS[*]} --permute --json $EXTRA_ARGS
else
  ./run.sh --username ${TOKENS[*]} --permute --json
fi
