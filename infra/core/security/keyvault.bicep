@description('The location to deploy the key vault')
param location string = resourceGroup().location

@description('Tags for the key vault')
param tags object = {}

@description('The name of the key vault')
param name string

@description('The SKU of the key vault')
param skuName string = 'standard'

resource keyVault 'Microsoft.KeyVault/vaults@2022-07-01' = {
  name: name
  location: location
  tags: tags
  properties: {
    tenantId: subscription().tenantId
    sku: {
      family: 'A'
      name: skuName
    }
    accessPolicies: []
    enabledForTemplateDeployment: true
    enableRbacAuthorization: false
    enableSoftDelete: true
    softDeleteRetentionInDays: 7
  }
}

output name string = keyVault.name
output endpoint string = keyVault.properties.vaultUri