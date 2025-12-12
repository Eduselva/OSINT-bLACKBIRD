#!/usr/bin/env bash
set -euo pipefail

# scan_save.sh <username|file|names...> -- optional extra args
USERNAMES=()
EXTRA_ARGS=()

# parse args: usernames before '--', extra args after '--'
while [ "$#" -gt 0 ]; do
  case "$1" in
    --)
      shift
      while [ "$#" -gt 0 ]; do
        EXTRA_ARGS+=("$1")
        shift
      done
      break
      ;;
    -*)
      EXTRA_ARGS+=("$1")
      shift
      if [ "$#" -gt 0 ] && [[ ! "$1" == --* ]]; then
        EXTRA_ARGS+=("$1")
        shift
      fi
      ;;
    *)
      USERNAMES+=("$1")
      shift
      ;;
  esac
done

if [ ${#USERNAMES[@]} -eq 0 ]; then
  USERNAMES+=("johndoe")
fi

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p blackbird/results/examples

for USERNAME in "${USERNAMES[@]}"; do
  echo "Running blackbird for username: ${USERNAME}"
  if [ ${#EXTRA_ARGS[@]} -gt 0 ]; then
    ./run.sh --username "${USERNAME}" --json "${EXTRA_ARGS[@]}"
  else
    ./run.sh --username "${USERNAME}" --json
  fi

  # Find the last generated JSON for this user and copy it to examples
  latest=$(ls -1t blackbird/results/${USERNAME}_*_blackbird.json 2>/dev/null || true)
  if [ -n "$latest" ]; then
    src=$(echo "$latest" | head -n1)
    dst="blackbird/results/examples/$(basename "$src")"
    cp "$src" "$dst"
    echo "Saved result to ${dst}"
  else
    # fallback: any last json
    latest_all=$(ls -1t blackbird/results/*_blackbird.json 2>/dev/null || true)
    if [ -n "$latest_all" ]; then
      src=$(echo "$latest_all" | head -n1)
      dst="blackbird/results/examples/$(basename "$src")"
      cp "$src" "$dst"
      echo "Saved result to ${dst}"
    else
      echo "No JSON result found in blackbird/results/"
      exit 1
    fi
  fi
done
