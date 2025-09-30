@description('The location to deploy the API container app')
param location string = resourceGroup().location

@description('Tags for the API container app')
param tags object = {}

@description('The name of the API container app')
param name string

@description('The name of the container apps environment')
param containerAppsEnvironmentName string

@description('The name of the container registry')
param containerRegistryName string

@description('The MySQL connection string')
@secure()
param mysqlConnectionString string

@description('The image name for the API container')
param imageName string = ''

resource containerAppsEnvironment 'Microsoft.App/managedEnvironments@2022-03-01' existing = {
  name: containerAppsEnvironmentName
}

resource containerRegistry 'Microsoft.ContainerRegistry/registries@2022-02-01-preview' existing = {
  name: containerRegistryName
}

resource apiContainerApp 'Microsoft.App/containerApps@2022-03-01' = {
  name: name
  location: location
  tags: union(tags, {
    'azd-service-name': 'api'
  })
  identity: {
    type: 'SystemAssigned'
  }
  properties: {
    managedEnvironmentId: containerAppsEnvironment.id
    configuration: {
      secrets: [
        {
          name: 'registrypassword'
          value: containerRegistry.listCredentials().passwords[0].value
        }
        {
          name: 'mysqlconnectionstring'
          value: mysqlConnectionString
        }
      ]
      registries: [
        {
          server: containerRegistry.properties.loginServer
          username: containerRegistry.listCredentials().username
          passwordSecretRef: 'registrypassword'
        }
      ]
      ingress: {
        external: true
        targetPort: 5000
        allowInsecure: false
        traffic: [
          {
            latestRevision: true
            weight: 100
          }
        ]
      }
    }
    template: {
      containers: [
        {
          name: 'api'
          image: !empty(imageName) ? imageName : 'mcr.microsoft.com/azure-databases/data-api-builder:latest'
          env: [
            {
              name: 'MYSQL_CONNECTION_STRING'
              secretRef: 'mysqlconnectionstring'
            }
          ]
          resources: {
            cpu: json('0.25')
            memory: '0.5Gi'
          }
        }
      ]
      scale: {
        minReplicas: 0
        maxReplicas: 1
        rules: [
          {
            name: 'http-scaling-rule'
            http: {
              metadata: {
                concurrentRequests: '10'
              }
            }
          }
        ]
      }
    }
  }
}

// Note: MySQL connection string is stored directly in Container Apps secrets
// which are encrypted at rest by Azure.

output name string = apiContainerApp.name
output uri string = 'https://${apiContainerApp.properties.configuration.ingress.fqdn}'
output identityPrincipalId string = apiContainerApp.identity.principalId