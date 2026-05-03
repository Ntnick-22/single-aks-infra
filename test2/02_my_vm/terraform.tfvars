vms = {
    "MYVPN_SERVER" = {
        name           = "MYVPN-SERVER"
        size           = "Standard_D2s_v3"
        subnet_key     = "vpn-vnet.vpn-subnet"
        admin_username = "azureuser"
    
        additional_inbound_rules = [
         {
        name     = "Allow-All-Inbound"
        priority = 110
        protocol = "*"
        port     = "*"
        source   = "*"
      }
    ]
  }
}
