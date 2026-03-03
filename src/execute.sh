#!/bin/sh

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

. /usr/local/app/src/tools/common.sh
cd $SCRIPT_DIR

log "INFO" "Executing main.py"

python3 ./main.py
