#!/bin/bash

# Export n8n workflows and credentials
# This script should be run when your n8n instance is running

echo "Exporting n8n workflows and credentials..."

# Create exports directory if it doesn't exist
mkdir -p exports

# Export workflows
echo "Exporting workflows..."
docker exec n8n_app n8n export:workflow --all --output=workflows.json
if [ $? -eq 0 ]; then
    # Copy the exported file from the container to local filesystem
    docker cp n8n_app:/home/node/workflows.json ./exports/workflows.json
    echo "Workflows exported successfully to ./exports/workflows.json"
else
    echo "Failed to export workflows"
    exit 1
fi

# Export credentials
echo "Exporting credentials..."
docker exec n8n_app n8n export:credentials --all --output=credentials.json
if [ $? -eq 0 ]; then
    # Copy the exported file from the container to local filesystem
    docker cp n8n_app:/home/node/credentials.json ./exports/credentials.json
    echo "Credentials exported successfully to ./exports/credentials.json"
else
    echo "Failed to export credentials"
    exit 1
fi

echo "Export completed successfully!"
echo "Files are located in the ./exports directory"
echo "Remember to securely store these files as they contain sensitive information"