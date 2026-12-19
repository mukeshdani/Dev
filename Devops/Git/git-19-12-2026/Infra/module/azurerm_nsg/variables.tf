variable "nsgs" {
  type = map(object({
    name               = string
    resource_group_key = string
    rules = map(object({
      name                   = string
      priority               = number
      protocol               = string
      destination_port_range = string
    }))
  }))
}

variable "nsg_associations" {
  type = map(object({
    nic_key = string
    nsg_key = string
  }))
  default = {}
}

variable "location" {
  type = string
}

variable "resource_group_names" {
  type = map(string)
}

variable "nic_ids" {
  type    = map(string)
  default = {}
}
