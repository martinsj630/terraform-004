variable "nsg-name" {
type = string
}

variable "rg-name" {
type = string
}
variable "location" {
  type = string
}

variable "rules" {
  description = "Mapa de regras de segurança a aplicar no NSG."
  type = map(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = optional(string)
    source_port_ranges         = optional(list(string))
    destination_port_range     = optional(string)
    destination_port_ranges    = optional(list(string))
    source_address_prefix      = optional(string)
    source_address_prefixes    = optional(list(string))
    destination_address_prefix = optional(string)
    destination_address_prefixes = optional(list(string))
  }))

  default = {}
}

variable "tags" {
type        = map(string)
default = {
}
}
