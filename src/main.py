#!/usr/bin/env python3

import selenium
from logger import Logger, logLevel
from colorama import init, Fore, Back, Style

logger = Logger(logLevel.DBG)
logger.log('Hello from docker', logLevel.INFO)

