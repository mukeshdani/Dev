variable "location" {
  type = string
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnets" {
  type = map(object({
    name               = string
    address_space      = string
    resource_group_key = string
  }))
}

variable "subnets" {
  type = map(object({
    name               = string
    address_prefix     = string
    resource_group_key = string
    vnet_key           = string
  }))
}

variable "nics" {
  type = map(object({
    name               = string
    resource_group_key = string
    subnet_key         = string
    public_ip_key      = optional(string)
  }))
}

variable "vms" {
  type = map(object({
    name               = string
    size               = string
    admin_username     = string
    resource_group_key = string
    nic_key            = string
    custom_data        = optional(string)
  }))
}

variable "public_ips" {
  type = map(object({
    name               = string
    resource_group_key = string
  }))
}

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
}

variable "admin_password" {
  type      = string
  sensitive = true
}
