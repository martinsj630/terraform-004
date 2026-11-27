location = "northeurope"
env      = "qua"
vnet_hub = {
  cidr                 = ["10.20.0.0/16"]
  dns                  = ["10.20.0.1"]
  firewall_subnet_cidr = "10.20.1.0/24"
  gateway_subnet_cidr  = "10.20.2.0/24"
  location             = "northeurope"
  rg-name              = "JoseMiranda-RG"
  vnet_hub_name        = "HUB"
}

vnets_spokes = {
  "spoke200" = {
    cidr    = ["10.200.0.0/16"]
    dns     = ["10.200.0.1"]
    rg-name = "JoseMiranda-RG"
    subnets = {
      "wfo" = "10.200.1.0/24"
      "wbo" = "10.200.2.0/24"
    }
  }
  "spoke300" = {
    cidr    = ["10.80.0.0/16"]
    dns     = ["10.80.0.1"]
    rg-name = "JoseMiranda-RG"
    subnets = {
      "web" = "10.80.1.0/24"
      "app" = "10.80.2.0/24"
    }
  }
}
spoke_nsg_rules = {
}
/*vms = {
  "devhashapp" = {
    admin_username = "admin_user"
    number_vms     = 2
    name           = "devhashapp"
    rg-name        = "JoseMiranda-RG"
    size           = "Standard_B2s_v2"
    subnet         = "wfo"
    vnet           = "app01"
    publicIP       = false
  }
}*/