#!/usr/bin/env bash
set -euo pipefail

site=$1
folder=$2

for page in index.html privacidade.html app/index.html; do
  place=$(dirname "$page")
  curl --silent --fail --location --max-time 30 "$site/$page" --output previous.html || continue
  for asset in $(grep --only-matching --extended-regexp 'assets/[A-Za-z0-9_-]+\.(css|js|webp|svg|mp4|webm)' previous.html | sort --unique); do
    [ -e "$folder/$place/$asset" ] && continue
    curl --silent --fail --location --max-time 30 --create-dirs "$site/$place/$asset" --output "$folder/$place/$asset" || continue
    echo "Kept $place/$asset"
  done
done
