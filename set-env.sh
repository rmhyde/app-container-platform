#!/bin/bash

# Load environment variables from .env file
if [ -f .env ]; then
    set -a
    source .env
    set +a
    echo "Environment variables loaded from .env"
else
    echo "Error: .env file not found"
    exit 1
fi