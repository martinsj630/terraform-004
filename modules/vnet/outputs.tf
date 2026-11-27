output "vnet-id" {
  value = azurerm_virtual_network.example.id
}

output "vnet-name" {
 value = azurerm_virtual_network.example.name
}

output "subnet-ids" {
  value = { for k, v in azurerm_subnet.subnets : k => v.id }
}

