variable "vm-name"{
type = string
}

variable "location"{
type = string
}

variable "publicIP"{
  type = bool
  description = "If need Public IP or not"
  default = false
}

variable "number_vms"{
type = number
description = "Number Of Vms To Create"
default = 1
}

variable "vnet"{
type = string
description = "Vnet Name to Attach VM"
}

variable "resource-group"{
type = string
}

variable "size"{
type = string
}

variable "admin_username"{
type = string
}

/*variable "admin_password" {
  type      = string
  sensitive = true
}*/

variable "os_type_storage"{
type = string
default = "Standard_LRS"
}

variable "so_info" {
  description = "Operating system image details"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-g2"
    version   = "latest"
  }
}

variable "subnet" {
    type = string
    description = "Subnet Name to Attach VM"
}

variable "tags" {
type        = map(string)
default = {
}
}

