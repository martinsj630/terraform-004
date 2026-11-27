module "hub" {
  source    = "../../modules/vnet"
  cidr      = var.vnet_hub.cidr
  dns       = var.vnet_hub.dns
  location  = local.location
  name-vnet = "${var.vnet_hub.vnet_hub_name}-${local.tags.environment}"
  rg-name   = var.vnet_hub.rg-name
  subnets = {
    "AzureFirewallSubnet" = var.vnet_hub.firewall_subnet_cidr
    "GatewaySubnet"       = var.vnet_hub.gateway_subnet_cidr
  }
  tags = local.tags
}

module "spokes" {
  source   = "../../modules/vnet" # Adjust path to your module
  for_each = var.vnets_spokes

  name-vnet = each.key
  rg-name   = each.value.rg-name
  cidr      = each.value.cidr
  dns       = each.value.dns
  subnets   = each.value.subnets
  tags      = local.tags
  location  = local.location
}



