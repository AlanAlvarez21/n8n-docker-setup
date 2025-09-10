#!/bin/bash

# Import n8n workflows and credentials
# This script should be run when your n8n instance is running

echo "Importing n8n workflows and credentials..."

# Check if exports directory exists
if [ ! -d "./exports" ]; then
    echo "Exports directory not found. Please run export-workflows.sh first."
    exit 1
fi

# Check if workflow file exists
if [ ! -f "./exports/workflows.json" ]; then
    echo "Workflows file not found. Please run export-workflows.sh first."
    exit 1
fi

# Check if credentials file exists
if [ ! -f "./exports/credentials.json" ]; then
    echo "Credentials file not found. Please run export-workflows.sh first."
    exit 1
fi

# Copy files to the container
echo "Copying files to n8n container..."
docker cp ./exports/workflows.json n8n_app:/home/node/workflows.json
docker cp ./exports/credentials.json n8n_app:/home/node/credentials.json

# Import workflows
echo "Importing workflows..."
docker exec n8n_app n8n import:workflow --input=workflows.json
if [ $? -eq 0 ]; then
    echo "Workflows imported successfully"
else
    echo "Failed to import workflows"
    exit 1
fi

# Import credentials
echo "Importing credentials..."
docker exec n8n_app n8n import:credentials --input=credentials.json
if [ $? -eq 0 ]; then
    echo "Credentials imported successfully"
else
    echo "Failed to import credentials"
    exit 1
fi

echo "Import completed successfully!"
echo "Please review and activate your workflows in the n8n interface"