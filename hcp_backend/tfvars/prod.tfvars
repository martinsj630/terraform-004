location = "northeurope"
env = "prd"
vnets = {
  prod-vnet = {
    rg-name = "JoseMiranda-RG"
    cidr    = ["10.3.0.0/16"]
    dns     = ["10.3.0.4", "10.3.0.5"]
    subnets = {
      web = "10.3.1.0/24"
      app = "10.3.2.0/24"
      wfo = "10.3.3.0/24"
      wbo = "10.3.4.0/24"
      default = "10.3.5.0/24"
    }
  }
}