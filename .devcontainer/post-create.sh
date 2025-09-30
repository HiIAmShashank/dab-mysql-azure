#!/bin/bash

echo "Setting up DAB development environment for Azure MySQL..."

# Install Data API Builder CLI
echo "Installing Data API Builder CLI..."
dotnet tool install --global Microsoft.DataApiBuilder || dotnet tool update --global Microsoft.DataApiBuilder

# Verify installation
echo "Verifying DAB CLI installation..."
dab --version

# Install MySQL client for testing connections
echo "Installing MySQL client..."
apt-get update && apt-get install -y mysql-client

echo "Development environment setup complete!"
echo ""
echo "To test your setup:"
echo "1. Set your MYSQL_CONNECTION_STRING environment variable"
echo "2. Start the DAB server: cd src/api && dab start --config dab-config.json"
echo "3. Access the API at: http://localhost:5000/api"
echo "4. Access GraphQL at: http://localhost:5000/graphql"
echo ""
echo "For Azure deployment: azd up"