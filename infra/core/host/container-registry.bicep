@description('The location to deploy the container registry')
param location string = resourceGroup().location

@description('Tags for the container registry')
param tags object = {}

@description('The name of the container registry')
param name string

@description('The SKU of the container registry')
param sku string = 'Basic'

resource containerRegistry 'Microsoft.ContainerRegistry/registries@2022-02-01-preview' = {
  name: name
  location: location
  tags: tags
  sku: {
    name: sku
  }
  properties: {
    adminUserEnabled: true
  }
}

output name string = containerRegistry.name
output loginServer string = containerRegistry.properties.loginServer