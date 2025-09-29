@description('The location to deploy the MySQL server')
param location string = resourceGroup().location

@description('Tags for the MySQL server')
param tags object = {}

@description('The name of the MySQL server')
param serverName string

@description('The name of the MySQL database')
param databaseName string

@description('The administrator login for the MySQL server')
param administratorLogin string

@description('The administrator password for the MySQL server')
@secure()
param administratorPassword string

@description('The SKU name of the MySQL server')
param skuName string = 'Standard_B1ms'

@description('The tier of the MySQL server')
param tier string = 'Burstable'

@description('The version of the MySQL server')
param version string = '8.0'

resource mysqlServer 'Microsoft.DBforMySQL/flexibleServers@2021-12-01-preview' = {
  name: serverName
  location: location
  tags: tags
  sku: {
    name: skuName
    tier: tier
  }
  properties: {
    version: version
    administratorLogin: administratorLogin
    administratorLoginPassword: administratorPassword
    storage: {
      storageSizeGB: 32
      iops: 360
      autoGrow: 'Enabled'
    }
    backup: {
      backupRetentionDays: 7
      geoRedundantBackup: 'Disabled'
    }
    highAvailability: {
      mode: 'Disabled'
    }
    network: {
      publicNetworkAccess: 'Enabled'
    }
  }
}

resource mysqlDatabase 'Microsoft.DBforMySQL/flexibleServers/databases@2021-12-01-preview' = {
  parent: mysqlServer
  name: databaseName
  properties: {
    collation: 'utf8mb4_0900_ai_ci'
    charset: 'utf8mb4'
  }
}

resource mysqlFirewallRule 'Microsoft.DBforMySQL/flexibleServers/firewallRules@2021-12-01-preview' = {
  parent: mysqlServer
  name: 'AllowAzureServices'
  properties: {
    startIpAddress: '0.0.0.0'
    endIpAddress: '0.0.0.0'
  }
}

output serverName string = mysqlServer.name
output databaseName string = mysqlDatabase.name
output fullyQualifiedDomainName string = mysqlServer.properties.fullyQualifiedDomainName
output connectionString string = 'Server=${mysqlServer.properties.fullyQualifiedDomainName};Database=${databaseName};Uid=${administratorLogin};Pwd=${administratorPassword};SslMode=Required;'