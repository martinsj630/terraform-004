location = "northeurope"
env      = "dev"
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
  "app01" = {
    cidr    = ["10.30.0.0/16"]
    dns     = ["10.30.0.1"]
    rg-name = "JoseMiranda-RG"
    subnets = {
      "wfo" = "10.30.10.0/24"
      "wbo" = "10.30.3.0/24"
    }
  }
  "app02" = {
    cidr    = ["10.40.0.0/16"]
    dns     = ["10.40.0.1"]
    rg-name = "JoseMiranda-RG"
    subnets = {
      "web" = "10.40.1.0/24"
      "app" = "10.40.2.0/24"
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