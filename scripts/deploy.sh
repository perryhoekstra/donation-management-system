#!/bin/bash
set -e

echo "Starting deployment..."

# Build TypeScript
echo "Building TypeScript..."
npm run build

# Navigate to Terraform directory
cd terraform

# Initialize Terraform if needed
if [ ! -d ".terraform" ]; then
    echo "Initializing Terraform..."
    terraform init
fi

# Plan infrastructure changes
echo "Planning infrastructure changes..."
terraform plan -out=tfplan

# Apply infrastructure changes
echo "Applying infrastructure changes..."
terraform apply tfplan

# Clean up plan file
rm tfplan

echo "Deployment completed successfully!"
echo "API Endpoint:"
terraform output api_endpoint