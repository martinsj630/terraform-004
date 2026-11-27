variable "name-vnet" {
  type = string
}

variable "rg-name" {
  type = string
}

variable "location" {
  type = string
}

variable "cidr" {
  type = list(string)
}

variable "dns" {
  type = list(string)
  default = [" "]
}

variable "subnets" {
type = map(string)
default = {
}
}

variable "tags" {
type        = map(string)
default = {
}

}