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

echo "initializing terraform $TFSTATE_RESOURCE_GROUP_NAME" 

terraform init \
  -backend-config="resource_group_name=$TFSTATE_RESOURCE_GROUP_NAME" \
  -backend-config="storage_account_name=$TFSTATE_STORAGE_ACCOUNT_NAME" \
  -backend-config="container_name=$TFSTATE_CONTAINER_NAME" \
  -backend-config="key=$TFSTATE_KEY" 