location = "northeurope"
 env = "dev"
vnets = {
  dev-vnet = {
    rg-name = "JoseMiranda-RG"
    cidr    = ["10.2.0.0/16"]
    dns     = ["10.2.0.4", "10.2.0.5"]
    subnets = {
      web = "10.2.1.0/24"
      app = "10.2.2.0/24"
      wfo = "10.2.3.0/24"
      wbo = "10.2.4.0/24"
    }
  }
}

vms = {
dvappfunc = {
    name = "dvappfunc"
    rg-name = "JoseMiranda-RG"
    size = "Standard_B2s_v2"
    admin_username = "admin_user"
    admin_password = "Jogador12#2026!"
    number_vms = 2
    subnet = "web"
    vnet = "dev-vnet"
}

dvwfo = {
    name = "dvwfo"
    rg-name = "JoseMiranda-RG"
    size = "Standard_B2s_v2"
    admin_username = "admin_user"
    admin_password = "Jogador12#2026!"
    number_vms = 1
    subnet = "app"
    vnet = "dev-vnet"
}




}
