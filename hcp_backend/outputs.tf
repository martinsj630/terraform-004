output "hub-vnet-name" {
  value = module.hub.vnet-name
}

output "hub-id-vnet" {
  value = module.hub.vnet-id
}

output "spokes_ids" {
  value = {
    for k, v in module.spokes : k => v.vnet-id
  }
}
/*output "kv-id" {
  value = azurerm_key_vault.kv.id
}*/

output "publics_ip_VMs" {
  value = {
    for k, v in module.vms : k => v.vm-public-ip
  }
}

output "count-types-vm" {
  value = length(var.vms)


}

output "subnet-id" {
  value = {
    for k, v in module.vms : k => v.subnet-id
  }
}

output "vms-names" {
  value = {
    for k, v in module.vms : k => v.vm-name
  }
}

/*output "lbs" {
  value = {
    for k, v in azurerm_lb.lbs : k => v.id
  }
}*/