#!/bin/bash
set -e

cd /opt/docker-registry

echo "[$(date)] Stopping registry..."
docker compose stop registry

echo "[$(date)] Running garbage-collect..."
docker run --rm \
  -v /opt/docker-registry/data:/var/lib/registry \
  registry:2 registry garbage-collect --delete-untagged /etc/docker/registry/config.yml

echo "[$(date)] Starting registry..."
docker compose start registry

echo "[$(date)] GC completed successfully."