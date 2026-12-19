variable "vnets" {
  type = map(object({
    name               = string
    address_space      = string
    resource_group_key = string
  }))
}

variable "location" {
  type = string
}

variable "resource_group_names" {
  type = map(string)
}
