resource "azurerm_virtual_network" "example" {
  name                = var.name-vnet
  location            = var.location
  resource_group_name = var.rg-name
  address_space       = var.cidr
  dns_servers         = var.dns

  tags = var.tags
}

resource "azurerm_subnet" "subnets" {
  for_each             = var.subnets
  name                 = each.key
  resource_group_name  = var.rg-name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = [each.value]
}