#!/bin/bash
SERVICE_NAME=$1

if [ -z "$SERVICE_NAME" ]; then
    echo "Error: No service name provided."
    exit 1
fi

docker compose pull $SERVICE_NAME

docker compose --env-file .env up -d --no-deps $SERVICE_NAME

docker image prune -f

echo "Successfully updated $SERVICE_NAME!"
