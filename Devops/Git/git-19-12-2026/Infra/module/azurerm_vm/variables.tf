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

variable "location" {
  type = string
}

variable "resource_group_names" {
  type = map(string)
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "nic_ids" {
  type = map(string)
}
