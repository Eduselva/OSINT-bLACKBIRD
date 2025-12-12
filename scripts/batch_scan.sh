#!/usr/bin/env bash
set -euo pipefail

# Batch scan script
# Usage:
#  ./batch_scan.sh names.txt [extra run.sh args]
#  ./batch_scan.sh name1 name2 name3 [extra run.sh args]

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <file_or_names> [extra run args]"
  exit 1
fi

EXTRA_ARGS=()
USERNAMES=()

# parse arguments; usernames until '--', then extra args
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
      # option without separator; treat as extra arg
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

# If the first single username is a file, and no other usernames were specified, read it
if [ ${#USERNAMES[@]} -eq 1 ] && [ -f "${USERNAMES[0]}" ]; then
  FILE="${USERNAMES[0]}"
  USERNAMES=()
  while IFS= read -r line || [ -n "$line" ]; do
    line="$(echo "$line" | xargs)"
    [ -z "$line" ] && continue
    case "$line" in
      \#*) continue ;;
    esac
    USERNAMES+=("$line")
  done < "$FILE"
fi

mkdir -p blackbird/results/examples

echo "Found ${#USERNAMES[@]} usernames to scan"

for u in "${USERNAMES[@]}"; do
  echo "Scanning: $u"
  # join extra args back into a string
  if [ ${#EXTRA_ARGS[@]} -gt 0 ]; then
    ./run.sh --username "$u" --json "${EXTRA_ARGS[@]}"
  else
    ./run.sh --username "$u" --json
  fi
  # move latest json for this user to examples
  latest=$(ls -1t blackbird/results/${u}_*_blackbird.json 2>/dev/null || true)
  if [ -n "$latest" ]; then
    src=$(echo "$latest" | head -n1)
    dst="blackbird/results/examples/$(basename "$src")"
    cp "$src" "$dst"
    echo "Saved $dst"
  else
    # fallback
    latest_all=$(ls -1t blackbird/results/*_blackbird.json 2>/dev/null || true)
    if [ -n "$latest_all" ]; then
      src=$(echo "$latest_all" | head -n1)
      dst="blackbird/results/examples/$(basename "$src")"
      cp "$src" "$dst"
      echo "Saved $dst"
    else
      echo "Warning: no result json for $u"
    fi
  fi
done

echo "Batch scan completed"
