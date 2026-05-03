vnets  =   {
  "core-vnet" = {
    address_space = ["10.224.0.0/12"]
    subnets = {
      "core-subnet" = {
        address_prefixes = ["10.224.0.0/16"]
        service_endpoints = ["Microsoft.Storage", "Microsoft.Sql", "Microsoft.ContainerRegistry"]
  }
    }
  }

    "vpn-vnet" = {
        address_space = ["10.20.0.0/16"]
        subnets = {
            "vpn-subnet" = {
                address_prefixes = ["10.20.1.0/24"]
            
            }
        }           
    }
 }

