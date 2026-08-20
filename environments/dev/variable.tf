variable "rgs" {
  type = map(object({
    rg_name  = string
    location = string
    tags     = optional(map(string))
  }))
}
variable "vnets" {
  description = "Virtual Network Details"
  type = map(object({
    vnet_name     = string
    location      = string
    rg_name       = string
    address_space = list(string)
    tags          = optional(map(string))
  }))
}

variable "subnets" {
  description = "Subnet Details"
  type = map(object({
    subnet_name      = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))
}
