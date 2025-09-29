#!/bin/bash

echo "Setting up DAB MySQL development environment..."

# Wait for MySQL to be ready
echo "Waiting for MySQL to be ready..."
until mysql -h mysql -u dabuser -p<your-pass-here> -e "SELECT 1" >/dev/null 2>&1; do
  sleep 5
done

echo "MySQL is ready!"

# Install Data API Builder CLI
echo "Installing Data API Builder CLI..."
dotnet tool install --global Microsoft.DataApiBuilder || dotnet tool update --global Microsoft.DataApiBuilder

# Verify installation
echo "Verifying DAB CLI installation..."
dab --version

echo "Development environment setup complete!"
echo "You can now:"
echo "1. Test the database connection: mysql -h mysql -u dabuser -p<your-pass-here> SalesLT"
echo "2. Start the DAB server: cd src/api && dab start --config dab-config.json"
echo "3. Access the API at: http://localhost:5000/api"
echo "4. Access GraphQL at: http://localhost:5000/graphql"