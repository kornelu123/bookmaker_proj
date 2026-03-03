#!/bin/bash

. ./src/tools/common.sh

CONTAINER_NAME="bookmaker_img"
IMAGE_NAME="bookmaker_proj"

run_docker() {
  docker run --rm -t ${IMAGE_NAME} ./src/prepare.sh
  docker run --rm -t ${IMAGE_NAME} ./src/execute.sh
}

if docker image inspect "$IMAGE_NAME" > /dev/null 2>&1; then
  log "INFO" "$IMAGE_NAME docker image exists locally"
  log "INFO" "Running image"

  # Check if container exists
  if [ -z $(docker ps -a --format '{{.Names}}' | grep -q "^$CONTAINER_NAME$" > /dev/null 2>&1) ]; then
    docker build -t "$IMAGE_NAME" .
  fi
else
  log "INFO" "$IMAGE_NAME docker image doesn't exist locally"
  log "INFO" "Building and running image"

  docker build -t "$IMAGE_NAME" .
fi

run_docker

log "INFO" "Done!"

exit 0
