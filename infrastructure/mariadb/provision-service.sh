#!/usr/bin/env bash
set -euo pipefail

# Load Docker Compose environment variables
set -a
source .env
set +a

SERVICE="${1:?Usage: ./provision-service.sh <service>}"

FILE="provisioning/${SERVICE}.sql"
ROOT_PASSWORD_FILE="/var/docker/infrastructure/secrets/mariadb_root_password.txt"
SERVICE_PASSWORD_FILE="/var/docker/infrastructure/secrets/${SERVICE}_password.txt"

# Validate files
for FILE_TO_CHECK in "$FILE" "$ROOT_PASSWORD_FILE" "$SERVICE_PASSWORD_FILE"; do
    if [[ ! -f "$FILE_TO_CHECK" ]]; then
        echo "Error: File not found: $FILE_TO_CHECK" >&2
        exit 1
    fi
done

# Read secrets
MARIADB_ROOT_PASSWORD="$(< "$ROOT_PASSWORD_FILE")"
DB_PASSWORD="$(< "$SERVICE_PASSWORD_FILE")"

echo "Provisioning ${SERVICE}..."

# Export variables for envsubst
export DB_PASSWORD

envsubst < "$FILE" | docker compose exec -T mariadb \
    mariadb \
        --user=root \
        --password="$MARIADB_ROOT_PASSWORD" \
        --default-character-set=utf8mb4

echo "Successfully provisioned ${SERVICE}."