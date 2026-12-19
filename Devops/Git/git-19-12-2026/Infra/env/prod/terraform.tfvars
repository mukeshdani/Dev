location        = "East US"
resource_groups = { prod = { name = "rg-prod", location = "East US" } }
vnets           = { prod = { name = "vnet-prod", address_space = "10.30.0.0/16", resource_group_key = "prod" } }
subnets         = { prod = { name = "snet-prod", address_prefix = "10.30.1.0/24", resource_group_key = "prod", vnet_key = "prod" } }
nics            = { prod_vm = { name = "nic-prod-vm", resource_group_key = "prod", subnet_key = "prod", public_ip_key = "prod_vm" } }
public_ips      = { prod_vm = { name = "pip-prod-vm", resource_group_key = "prod" } }
nsgs = {
  prod = {
    name               = "nsg-prod"
    resource_group_key = "prod"
    rules = {
      ssh   = { name = "AllowSSH", priority = 100, protocol = "Tcp", destination_port_range = "22" }
      nginx = { name = "AllowHTTP", priority = 110, protocol = "Tcp", destination_port_range = "80" }
    }
  }
}
nsg_associations = { prod_vm = { nic_key = "prod_vm", nsg_key = "prod" } }
vms = {
  prod = {
    name               = "vm-prod"
    size               = "Standard_B1s"
    admin_username     = "azureuser"
    resource_group_key = "prod"
    nic_key            = "prod_vm"
    custom_data        = <<-EOT
      #!/bin/bash
      apt-get update
      apt-get install -y nginx
      systemctl enable --now nginx
    EOT
  }
}
