#!/usr/bin/env bash

set -Eeuo pipefail

if [[ -z "${ENCRYPTION_KEY:-}" ]]; then
    echo "ENCRYPTION_KEY must be set to a persistent secret." >&2
    exit 1
fi
if (( ${#ENCRYPTION_KEY} < 32 )); then
    echo "ENCRYPTION_KEY must be at least 32 characters long." >&2
    exit 1
fi

PORT="${PORT:-10000}"
if [[ ! "$PORT" =~ ^[0-9]{1,5}$ ]]; then
    echo "PORT must be a number between 1 and 65535." >&2
    exit 1
fi

PORT_NUMBER=$((10#$PORT))
if (( PORT_NUMBER < 1 || PORT_NUMBER > 65535 )); then
    echo "PORT must be a number between 1 and 65535." >&2
    exit 1
fi

echo "==> Running database migrations..."
php spark migrate

echo "==> Starting CodeIgniter on port ${PORT_NUMBER}..."
exec php -S "0.0.0.0:${PORT_NUMBER}" -t public public/index.php
