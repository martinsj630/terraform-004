variable "location" {
  type    = string
  default = "northeurope"
  validation {
    condition     = contains(["northeurope", "westeurope"], var.location)
    error_message = "Set Location to 'northeurope' or 'westeurope'"
  }
}

variable "env" {
  type    = string
  default = "dev"
  validation {
    condition     = contains(["dev", "qua", "prd"], var.env)
    error_message = "Set ENV to 'dev', 'qua' or 'prd'"
  }
}
variable "vnets_spokes" {
  type = map(object({
    rg-name = string
    cidr    = list(string)
    dns     = optional(list(string), [])
    subnets = optional(map(string))
  }))
  default = {}
}
variable "spoke_nsg_rules" {
  description = "Regras adicionais por chave 'vnet-subnet'."
  type = map(map(object({
    name                         = string
    priority                     = number
    direction                    = string
    access                       = string
    protocol                     = string
    source_port_range            = optional(string)
    source_port_ranges           = optional(list(string))
    destination_port_range       = optional(string)
    destination_port_ranges      = optional(list(string))
    source_address_prefix        = optional(string)
    source_address_prefixes      = optional(list(string))
    destination_address_prefix   = optional(string)
    destination_address_prefixes = optional(list(string))
  })))
  default = {}
}


variable "vnet_hub" {
  type = object({
    vnet_hub_name        = string
    rg-name              = string
    cidr                 = list(string)
    location             = string
    dns                  = optional(list(string), [])
    firewall_subnet_cidr = string
    gateway_subnet_cidr  = string
  })
  # 1. Valida sintaxe CIDR e tamanho mínimo (/26) da AzureFirewallSubnet
  validation {
    condition = (
      can(cidrnetmask(var.vnet_hub.firewall_subnet_cidr)) &&
      tonumber(split("/", var.vnet_hub.firewall_subnet_cidr)[1]) <= 26
    )
    error_message = "O firewall_subnet_cidr tem de ser um bloco CIDR válido com máscara /26 ou maior (ex.: 10.0.1.0/26)."
  }

  # 2. Valida sintaxe CIDR e tamanho mínimo (/27) da GatewaySubnet
  validation {
    condition = (
      can(cidrnetmask(var.vnet_hub.gateway_subnet_cidr)) &&
      tonumber(split("/", var.vnet_hub.gateway_subnet_cidr)[1]) <= 27
    )
    error_message = "O gateway_subnet_cidr tem de ser um bloco CIDR válido com máscara /27 ou maior (ex.: 10.0.2.0/27)."
  }
}

variable "vms" {
  type = map(object({
    name           = string
    rg-name        = string
    size           = string
    number_vms     = number
    admin_username = string
    subnet         = string
    vnet           = string
    publicIP       = bool
  }))
  default = {} # <-- Makes the entire variable optional

}


