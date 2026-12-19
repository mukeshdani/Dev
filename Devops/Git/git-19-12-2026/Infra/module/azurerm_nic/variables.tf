variable "nics" {
  type = map(object({
    name               = string
    resource_group_key = string
    subnet_key         = string
    public_ip_key      = optional(string)
  }))
}

variable "location" {
  type = string
}

variable "resource_group_names" {
  type = map(string)
}

variable "subnet_ids" {
  type = map(string)
}

variable "public_ip_ids" {
  type    = map(string)
  default = {}
}
