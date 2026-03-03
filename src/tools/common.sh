#!/bin/sh

WHITE=$(tput setaf 7)
BLUE=$(tput setaf 4)
GREEN=$(tput setaf 2)
RED=$(tput setaf 1)
NC=$(tput sgr0)

log() {
  LOG_LVL=$1
  MSG=$2

  COLOR=$WHITE

  if [ $LOG_LVL == "ERR" ]; then
    COLOR=${RED}
  elif [ $LOG_LVL == "DBG" ]; then
    COLOR=${BLUE}
  elif [ $LOG_LVL == "INFO" ]; then
    COLOR=${GREEN}
  else
    echo "Incorrect debug level\n"
    return -1
  fi


  echo "[${COLOR}${LOG_LVL}${NC}] ${MSG}"
}
