output "vms-id" {
  value = azurerm_windows_virtual_machine.vm[*].id
}

output "vm-name" {
  value = azurerm_windows_virtual_machine.vm[*].name
}

output "subnet-id" {
  value = data.azurerm_subnet.subnet.id
}

output "nic-id" {
  value = azurerm_network_interface.nic[*].id
}

output "vm-admin-password" {
  value = azurerm_windows_virtual_machine.vm[*].admin_password
  sensitive = true
}

output "vm-public-ip" {
  value = var.publicIP ? azurerm_public_ip.publicIP[*].ip_address : null
}

