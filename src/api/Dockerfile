FROM mcr.microsoft.com/azure-databases/data-api-builder:latest

COPY src/api/dab-config.json /App/dab-config.json

EXPOSE 5000

# Set environment variables for development
ENV ASPNETCORE_ENVIRONMENT=Development