from enum import Enum
from colorama import init, Fore, Back, Style

# Initialize colorama - this is crucial for Windows compatibility
# For Linux/Mac, it still works fine
init(autoreset=True)

class logLevel(Enum):
    DBG = 0
    INFO = 1
    WARN = 2
    ERR = 3

# Using colorama constants instead of raw ANSI codes
log_color = {
    logLevel.DBG: Fore.BLUE,
    logLevel.INFO: Fore.GREEN,
    logLevel.WARN: Fore.YELLOW,  # Changed from BLUE to CYAN for better visibility
    logLevel.ERR: Fore.RED
}

# Optional: Add background colors or styles for more visibility
log_style = {
    logLevel.DBG: Style.BRIGHT,
    logLevel.INFO: Style.NORMAL,
    logLevel.WARN: Style.BRIGHT,
    logLevel.ERR: Style.BRIGHT + Back.BLACK  # Add black background for errors
}

class Logger:
    def __init__(self, log_lvl=logLevel.WARN):
        self.log_lvl = log_lvl

    def log(self, message, log_lvl):
        if log_lvl.value >= self.log_lvl.value:
            color = log_color.get(log_lvl, "")
            style = log_style.get(log_lvl, "")
            print(f"[{style}{color}{log_lvl.name}{Style.RESET_ALL}] {message}")
