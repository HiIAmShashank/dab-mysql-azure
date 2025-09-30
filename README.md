# Data API Builder for Azure MySQL

A complete Data API Builder (DAB) deployment for Azure Container Apps. This project automatically generates both REST and GraphQL APIs over your existing Azure MySQL database using Microsoft's Data API Builder.

## 🚀 What This Project Does

This is a **backend-as-a-service** solution that:

- ✅ **Auto-generates REST & GraphQL APIs** from your MySQL database schema
- ✅ **Deploys to Azure Container Apps** with auto-scaling (scales to zero!)
- ✅ **Cost-optimized infrastructure** (~$5-7/month, $0 when idle)
- ✅ **Connects to existing Azure MySQL** - no database deployment needed
- ✅ **Secure secret management** with encrypted Container Apps secrets

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Quick Start - Azure Deployment](#quick-start---azure-deployment)
3. [Local Development](#local-development)
4. [API Endpoints](#api-endpoints)
5. [Architecture Overview](#architecture-overview)
6. [Cost Information](#cost-information)
7. [Configuration](#configuration)
8. [Managing Deployments](#managing-deployments)
9. [Cleanup](#cleanup)
10. [Troubleshooting](#troubleshooting)

---

## Prerequisites

- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) installed and logged in
- [Azure Developer CLI (azd)](https://docs.microsoft.com/en-us/azure/developer/azure-developer-cli/install-azd) installed
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) running (for local builds)
- An existing **Azure MySQL database** with the SalesLT schema
- MySQL connection details (server, username, password)

---

## Quick Start - Azure Deployment

### Step 1: Prepare Your MySQL Connection String

Convert your MySQL connection details to a connection string format:

**From your terminal command**:
\`\`\`bash
mysql -h <server url> -u <username> -p<password> --ssl-mode=REQUIRED --ssl-ca=<path-to-cert.pem>
\`\`\`

**To connection string format** (for Container Apps):
\`\`\`
Server=<server url>;Database=SalesLT;Uid=<username>;Pwd=<password>;SslMode=Required;
\`\`\`

**Important**: For Azure MySQL Flexible Server, you typically **do NOT need** the \`SslCa\` parameter in Container Apps. The DigiCert Global Root G2 certificate is already trusted by the container. Simply use \`SslMode=Required\`.

**Example**:
\`\`\`
Server=myserver.mysql.database.azure.com;Database=SalesLT;Uid=myuser@myserver;Pwd=mypassword;SslMode=Required;
\`\`\`

### Step 2: Initialize and Configure

\`\`\`bash
# Clone or navigate to your project directory
cd dab-mysql-azure

# Initialize azd (first time only)
azd init

# Set your MySQL connection string
azd env set MYSQL_CONNECTION_STRING "Server=<your-server>;Database=SalesLT;Uid=<username>;Pwd=<password>;SslMode=Required;"
\`\`\`

**Optional: Customize Resource Names**

\`\`\`bash
azd env set AZURE_RESOURCE_GROUP_NAME "rg-myapp-prod"
azd env set AZURE_CONTAINER_APP_NAME "ca-myapp-api"
azd env set AZURE_CONTAINER_REGISTRY_NAME "crmyappprod"  # No hyphens!
\`\`\`

### Step 3: Deploy to Azure

\`\`\`bash
# Deploy everything (infrastructure + application)
azd up
\`\`\`

### Step 4: Get Your API URL

\`\`\`bash
azd env get-values | grep API_BASE_URL
\`\`\`

### Step 5: Test Your API

\`\`\`bash
# Test REST API
curl https://<your-api-url>/api/Product

# Test GraphQL API
curl -X POST https://<your-api-url>/graphql \\
  -H "Content-Type: application/json" \\
  -d '{"query": "{ products { items { ProductID Name ListPrice } } }"}'
\`\`\`

---

## Local Development

### Setup Dev Container

\`\`\`bash
# Open in VS Code
code .

# Press F1 > "Dev Containers: Reopen in Container"

# Set connection string
export MYSQL_CONNECTION_STRING="Server=<your-server>;Database=SalesLT;Uid=<username>;Pwd=<password>;SslMode=Required;"

# Start DAB server
cd src/api
dab start --config dab-config.json
\`\`\`

Test locally at:
- REST: http://localhost:5000/api
- GraphQL: http://localhost:5000/graphql

---

## API Endpoints

### REST API

\`\`\`bash
# Get all products
GET /api/Product

# Get specific product
GET /api/Product/id/{id}

# Create product
POST /api/Product

# Update product
PUT /api/Product/id/{id}

# Delete product
DELETE /api/Product/id/{id}
\`\`\`

### GraphQL API

\`\`\`graphql
# Simple query
query {
  products {
    items {
      ProductID
      Name
      ListPrice
    }
  }
}

# Query with filtering
query GetProductsByCategory($categoryId: Int) {
  products(filter: { ProductCategoryID: { eq: $categoryId } }) {
    items {
      ProductID
      Name
      ListPrice
    }
  }
}
\`\`\`

---

## Architecture Overview

### Infrastructure Components

- **Azure Container Apps** - Hosts the DAB API service
  - Scales to zero when idle ($0 cost!)
  - Auto-scales from 0-1 replicas based on load
  - 0.25 vCPU, 0.5 GiB RAM
- **Container Apps Environment** - Hosting infrastructure (~$0.50-2/month)
- **Azure Container Registry** - Stores container images (~$5/month)
- **Log Analytics Workspace** - Monitoring and logging (free tier eligible)

**Note**: This deployment does NOT create a MySQL database. It connects to your existing Azure MySQL instance.

### Secret Management

- Connection string stored as encrypted Container Apps secret
- Passed as secure Bicep parameter (\`@secure()\`)
- Not visible in Azure Portal or logs
- Only accessible to running container

### Project Structure

\`\`\`
dab-mysql-azure/
├── src/api/
│   ├── dab-config.json       # DAB configuration
│   └── Dockerfile             # Container definition
├── infra/
│   ├── main.bicep             # Main infrastructure
│   └── app/api.bicep          # Container App config
├── .devcontainer/             # Dev container setup
├── azure.yaml                 # Azure Developer CLI config
├── CLAUDE.md                  # AI assistant guidance
└── README.md                  # This file
\`\`\`

---

## Cost Information

### Monthly Cost Estimate

| Component | Cost |
|-----------|------|
| Container Apps | $0 when idle |
| Container Apps Environment | ~$0.50-2 |
| Container Registry | ~$5 |
| Log Analytics | $0 (free tier) |
| **Total** | **~$5-7/month** |

### Scale-to-Zero Benefits

- **No traffic**: 0 replicas = $0 compute cost
- **First request**: Starts in 2-5 seconds
- **Active**: Processes requests normally
- **Idle**: Scales back to 0

Perfect for development, testing, and low-traffic APIs!

---

## Configuration

### Customize DAB Configuration

Edit \`src/api/dab-config.json\`:

\`\`\`json
{
  "entities": {
    "YourTable": {
      "source": "TableName",
      "permissions": [
        {
          "actions": ["read"],
          "role": "anonymous"
        }
      ]
    }
  }
}
\`\`\`

After changes:
\`\`\`bash
dab validate --config dab-config.json
azd deploy
\`\`\`

### Customize Resource Names

\`\`\`bash
azd env set AZURE_RESOURCE_GROUP_NAME "rg-myapp-prod"
azd env set AZURE_CONTAINER_APP_NAME "ca-myapp-api"
azd env set AZURE_CONTAINER_REGISTRY_NAME "crmyappprod"  # No hyphens!
azd env set AZURE_LOG_ANALYTICS_NAME "log-myapp-prod"
\`\`\`

**Naming constraints**:
- Container Registry: Alphanumeric only (5-50 chars, no hyphens)
- Others: Can use hyphens

---

## Managing Deployments

### Update Application

\`\`\`bash
# After modifying dab-config.json or Dockerfile
azd deploy
\`\`\`

### Update Infrastructure

\`\`\`bash
# After modifying Bicep templates
azd provision
\`\`\`

### Deploy Everything

\`\`\`bash
azd up
\`\`\`

### View Logs

\`\`\`bash
# View logs
azd logs

# Or use Azure CLI
az containerapp logs show --name <app-name> --resource-group <rg-name> --follow
\`\`\`

### Rotate Connection String

\`\`\`bash
azd env set MYSQL_CONNECTION_STRING "Server=<new-server>;..."
azd deploy
\`\`\`

---

## Cleanup

### Complete Cleanup (Recommended)

\`\`\`bash
azd down --force --purge
\`\`\`

**What this does**:
- ✅ Deletes all Azure resources
- ✅ Purges soft-deleted resources
- ✅ No confirmation prompts
- ✅ Cost after cleanup: **$0/month**

**Note**: Your external MySQL database is NOT affected.

### Verify Cleanup

\`\`\`bash
az group exists --name <resource-group-name>
# Should return: false
\`\`\`

---

## Troubleshooting

### Connection String Issues

Ensure format is correct:
\`\`\`
Server=<hostname>;Database=SalesLT;Uid=<user>;Pwd=<pass>;SslMode=Required;
\`\`\`

### API Returns 500 Errors

\`\`\`bash
# Validate DAB config
cd src/api
dab validate --config dab-config.json

# Check logs
azd logs
\`\`\`

### SSL Connection Errors

For Azure MySQL, you typically don't need the certificate path. Just use:
\`\`\`
SslMode=Required;
\`\`\`

### Cold Start Takes Too Long

This is expected when scaled to zero. First request takes 2-5 seconds.

**To keep instance running** (costs more):
Edit \`infra/app/api.bicep\`:
\`\`\`bicep
minReplicas: 1  # Change from 0
\`\`\`

### Docker Build Fails

Ensure Docker is running:
\`\`\`bash
docker ps
\`\`\`

### Deploy Fails with "Resource not found"

\`\`\`bash
# Provision infrastructure first
azd provision
azd deploy
\`\`\`

---

## Testing with Postman

Import collections from \`postman/\` directory:
- \`DAB-MySQL-API.postman_collection.json\` - API test suite
- \`Local-Environment.postman_environment.json\` - Local setup
- \`Azure-Environment.postman_environment.json\` - Azure setup

Update \`baseUrl\` variable to match your deployment.

---

## Frontend Integration Examples

### React/Next.js
\`\`\`javascript
const API_BASE = 'https://<your-api-url>';

// REST API
const products = await fetch(\`\${API_BASE}/api/Product\`).then(r => r.json());

// GraphQL
const data = await fetch(\`\${API_BASE}/graphql\`, {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    query: '{ products { items { ProductID Name ListPrice } } }'
  })
}).then(r => r.json());
\`\`\`

### Vue.js
\`\`\`javascript
const products = await axios.get(\`\${API_BASE}/api/Product\`);
\`\`\`

### Angular
\`\`\`typescript
getProducts() {
  return this.http.get(\`\${API_BASE}/api/Product\`);
}
\`\`\`

---

## Advanced Configuration

### Increase Resources

Edit \`infra/app/api.bicep\`:
\`\`\`bicep
resources: {
  cpu: json('0.5')      # Increase from 0.25
  memory: '1.0Gi'       # Increase from 0.5Gi
}
\`\`\`

### Keep Instance Always Running

\`\`\`bicep
scale: {
  minReplicas: 1        # Change from 0
  maxReplicas: 3
}
\`\`\`

After changes: \`azd provision\`

---

## Security Best Practices

### Production Checklist

- [ ] Restrict CORS origins in \`dab-config.json\`
- [ ] Implement authentication (Azure AD, JWT)
- [ ] Configure role-based access control
- [ ] Set up budget alerts
- [ ] Configure MySQL firewall rules
- [ ] Use SSL/TLS for database connections
- [ ] Regularly rotate connection strings

### Restrict CORS

Edit \`src/api/dab-config.json\`:
\`\`\`json
{
  "runtime": {
    "host": {
      "cors": {
        "origins": ["https://yourdomain.com"]
      }
    }
  }
}
\`\`\`

---

## Resources

- [Data API Builder Docs](https://learn.microsoft.com/azure/data-api-builder/)
- [Azure Container Apps Docs](https://learn.microsoft.com/azure/container-apps/)
- [Azure MySQL Docs](https://learn.microsoft.com/azure/mysql/)
- [Azure Developer CLI](https://learn.microsoft.com/azure/developer/azure-developer-cli/)

---

**Ready to deploy?** Start with the [Quick Start](#quick-start---azure-deployment) section! 🚀
