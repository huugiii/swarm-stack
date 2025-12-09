#!/bin/bash

STACK_TO_COPY=${STACK_TO_COPY:-""}

MANAGER_IP="217.154.63.34"
MANAGER_USER="root"
MANAGER_PATH="/root/docker-stack"

# Stacks
STACKS_SRC="./stacks"
STACKS_DEST="$MANAGER_PATH/"

# Scripts
SCRIPTS_SRC="."
SCRIPTS_DEST="$MANAGER_PATH/"

# Colors
RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
MAGENTA="\033[35m"
CYAN="\033[36m"
RESET="\033[0m"

# Create the destination directory on the manager
echo -e "${GREEN}Initializing manager...${RESET}"
ssh $MANAGER_USER@$MANAGER_IP "mkdir -p $MANAGER_PATH"

# Copy the stacks to the manager
echo -e "${GREEN}Copying stacks...${RESET}"
for STACK in $STACKS_SRC/*; do
    STACK_NAME=$(basename $STACK)
    if [ -n "$STACK_TO_COPY" ] && [ "$STACK_NAME" != "$STACK_TO_COPY" ]; then
        continue
    fi
    echo -e "> Copying $STACK_NAME..."
    scp -r $STACK $MANAGER_USER@$MANAGER_IP:$MANAGER_PATH/
    if [ $? -ne 0 ]; then
        echo -e "${RED}  - Failed to copy $STACK_NAME${RESET}"
        continue
    fi
    echo -e "${GREEN}  - Copied $STACK_NAME${RESET}"
done

# Copy the scripts to the manager
echo -e "${GREEN}Copying scripts...${RESET}"
for SCRIPT in $SCRIPTS_SRC/*.sh; do
    SCRIPT_NAME=$(basename $SCRIPT)
    echo -e "> Copying $SCRIPT_NAME..."
    scp $SCRIPT $MANAGER_USER@$MANAGER_IP:$SCRIPTS_DEST/$SCRIPT_NAME
    if [ $? -ne 0 ]; then
        echo -e "${RED}  - Failed to copy $SCRIPT_NAME${RESET}"
        continue
    fi
    echo -e "${GREEN}  - Copied $SCRIPT_NAME${RESET}"
done

echo -e "${GREEN}Done!${RESET}"
