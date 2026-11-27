resource "azurerm_virtual_network_peering" "peering_spokes_to_hub" {
  depends_on                = [module.spokes]
  for_each                  = module.spokes
  name                      = "peering-vnet_${each.key}-to-vnet_${module.hub.vnet-name}"
  resource_group_name       = var.vnet_hub.rg-name
  virtual_network_name      = each.key
  remote_virtual_network_id = module.hub.vnet-id

  allow_virtual_network_access = true
  allow_gateway_transit        = false
  //use_remote_gateways          = true

}

resource "azurerm_virtual_network_peering" "peering_hub_to_spokes" {
  depends_on                = [module.spokes]
  for_each                  = module.spokes
  name                      = "peering-${module.hub.vnet-name}-to-${each.key}"
  resource_group_name       = var.vnet_hub.rg-name
  virtual_network_name      = module.hub.vnet-name
  remote_virtual_network_id = each.value.vnet-id

  allow_virtual_network_access = true
  allow_forwarded_traffic      = true
  allow_gateway_transit        = true
  use_remote_gateways          = false
}

locals {
  all_subnets = merge([
    for vnet_key, vnet in var.vnets_spokes : {
      for subnet_key, subnet_cidr in vnet.subnets :
      "${vnet_key}-${subnet_key}" => {
        vnet_key   = vnet_key
        subnet_key = subnet_key
        rg_name    = vnet.rg-name
      }
    }
  ]...)
}

module "nsgs" {
  for_each = local.all_subnets
  source   = "../../modules/nsg"

  rg-name  = each.value.rg_name
  nsg-name = "subnet-${each.key}-nsg"
  tags     = local.tags
  location = local.location

  # Procura regras para "vnet-subnet"; se não existir, passa {} e mantém apenas os dois Deny
  rules = lookup(var.spoke_nsg_rules, each.key, {})
}

/*resource "azurerm_lb" "lbs" {
  //for_each = module.vms
  for_each = {
    for k, v in module.vms : k => v
    if length(v.vm-name) > 1
  }
  name                = "${each.key}-lb"
  location            = local.location
  resource_group_name = local.rg-name
  sku                 = "Basic"

  tags = local.tags

  frontend_ip_configuration {
    name                          = "PrivateFrontend"
    subnet_id                     = module.vms[each.key].subnet-id
    private_ip_address_allocation = "Dynamic"
    //public_ip_address_id = azurerm_public_ip.example.id
  }
}

resource "azurerm_lb_backend_address_pool" "backend-pool" {
  for_each        = azurerm_lb.lbs
  loadbalancer_id = each.value.id
  name            = "BackEndAddressPool"
}

resource "azurerm_network_interface_backend_address_pool_association" "backend-assoc" {
  for_each = {
    for item in flatten([
      for mod_key, mod_val in module.vms : [
        for idx, nic_id in mod_val.nic-id : {
          key     = "${mod_key}-${idx}"
          mod_key = mod_key
          nic_id  = nic_id
        }
      ]
      if length(mod_val.vm-name) > 1
    ]) : item.key => item
  }

  network_interface_id    = each.value.nic_id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend-pool[each.value.mod_key].id
}*/
resource "azurerm_subnet_network_security_group_association" "associacoes_nsg" {
  for_each                  = local.all_subnets
  subnet_id                 = module.spokes[each.value.vnet_key].subnet-ids[each.value.subnet_key]
  network_security_group_id = module.nsgs[each.key].nsg-id # Keep your existing output name
}
