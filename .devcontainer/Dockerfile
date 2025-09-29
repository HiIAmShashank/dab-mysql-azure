FROM mcr.microsoft.com/vscode/devcontainers/base:ubuntu

# Install MySQL client and network utilities
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get -y install mysql-client netcat-openbsd dnsutils \
    && apt-get clean -y && rm -rf /var/lib/apt/lists/*

# Install .NET SDK (for potential future development)
RUN wget https://packages.microsoft.com/config/ubuntu/20.04/packages-microsoft-prod.deb -O packages-microsoft-prod.deb \
    && dpkg -i packages-microsoft-prod.deb \
    && rm packages-microsoft-prod.deb \
    && apt-get update \
    && apt-get install -y dotnet-sdk-8.0

# Install Docker CLI (already handled by feature)
# Install Azure CLI
RUN curl -sL https://aka.ms/InstallAzureCLIDeb | bash