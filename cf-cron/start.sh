#!/usr/bin/env bash
set -euo pipefail

SUPERCRONIC_URL="https://github.com/aptible/supercronic/releases/download/v0.2.33/supercronic-linux-amd64"
SUPERCRONIC_SHA1SUM="71b0d58cc53f6bd72cf2f293e09e294b79c666d8"

if [[ ! -x ./supercronic ]]; then
  curl --fail --silent --location --show-error --retry 3 -o supercronic "${SUPERCRONIC_URL}"
  if ! echo "${SUPERCRONIC_SHA1SUM}  supercronic" | sha1sum -c - >&2; then
    rm -f supercronic
    echo "supercronic checksum mismatch" >&2
    exit 1
  fi
  chmod +x supercronic
fi

exec ./supercronic -passthrough-logs -json ./crontab 2>&1
