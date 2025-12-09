#!/usr/bin/env bash

set -euo pipefail

for STACK in $(ls -d */); do
    STACK_NAME=$(basename $STACK)

    echo "Deploying $STACK_NAME"
    docker stack deploy -c $STACK_NAME/docker-stack.yml $STACK_NAME
done
