variable "subnets" {
  type = map(object({
    name               = string
    address_prefix     = string
    resource_group_key = string
    vnet_key           = string
  }))
}

variable "resource_group_names" {
  type = map(string)
}

variable "vnet_names" {
  type = map(string)
}
