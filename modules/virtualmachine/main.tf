resource "azurerm_windows_virtual_machine" "vm" {
  count               = var.number_vms
  name                = format("%s%02d", var.vm-name, count.index + 1) # Produces dvappfunc01, dvappfunc02
  resource_group_name = var.resource-group
  location            = var.location
  size                = var.size
  admin_username      = var.admin_username
  admin_password      = random_password.admin.result
  network_interface_ids = [
    azurerm_network_interface.nic[count.index].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = var.os_type_storage
  }

  source_image_reference {
    publisher = var.so_info.publisher
    offer     = var.so_info.offer
    sku       = var.so_info.sku
    version   = var.so_info.version
  }

  tags = var.tags
}

resource "azurerm_network_interface" "nic" {
  count               = var.number_vms
  name                = "${format("%s%02d", var.vm-name, count.index + 1)}-nic01" # Produces dvappfunc01-nic01, etc.
  location            = var.location
  resource_group_name = var.resource-group
  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
     # Se var.publicIP for true, associa o IP correspondente; se for false, deixa null (sem IP público)
    public_ip_address_id = var.publicIP ? azurerm_public_ip.publicIP[count.index].id : null

  }

  tags = var.tags
}

resource "azurerm_public_ip" "publicIP" {
  count               = var.publicIP ? var.number_vms : 0
  name                = "${format("%s%02d", var.vm-name, count.index + 1)}-publicIP"
  resource_group_name = var.resource-group
  location            = var.location
  allocation_method   = "Static"
    sku                 = "Standard"


  tags = var.tags
}

resource "random_password" "admin" {
  length           = 16
  special          = true
  override_special = "!@#$%&*-?"
  min_lower        = 2
  min_upper        = 2
  min_numeric      = 2
  min_special      = 2
}

resource "azurerm_key_vault_secret" "admin_password" {
  name         = "VMs-${var.vm-name}-admin-password"
  value        = random_password.admin.result
  key_vault_id = data.azurerm_key_vault.existing.id
}

data "azurerm_key_vault" "existing" {
  name                = "${var.tags.environment}-vault-kv-01"
  resource_group_name = var.resource-group
}

data "azurerm_subnet" "subnet" {
  name                 = var.subnet
  virtual_network_name = var.vnet
  resource_group_name  = var.resource-group
}
 