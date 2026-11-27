module "vms" {
  source     = "../../modules/virtualmachine"
  for_each   = var.vms
  depends_on = [module.spokes]

  vm-name        = each.key
  subnet         = each.value.subnet
  vnet           = each.value.vnet
  size           = each.value.size
  number_vms     = each.value.number_vms
  resource-group = each.value.rg-name
  //admin_password = each.value.admin_password
  admin_username = each.value.admin_username
  tags           = local.tags
  location       = local.location
  publicIP       = each.value.publicIP
}




