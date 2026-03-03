FROM python:3.13-alpine

# Install system dependencies
RUN apk add --no-cache ncurses bash

# Create app user
RUN adduser -D -h /usr/local/app app

WORKDIR /usr/local/app

# Copy source code
COPY src ./src
COPY requirements.txt ./

# IMPORTANT: Fix for tput error - set TERM environment variable
ENV TERM=xterm

# Set proper permissions for ALL files
RUN chmod +x ./src/*.sh
RUN chmod +x ./src/*.py  # Make Python files executable too

# Run prepare script
RUN ./src/prepare.sh

# Switch to non-root user
USER app

# Install Python dependencies
RUN pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

# Default command
CMD ["./src/execute.sh"]
