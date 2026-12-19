location        = "East US"
resource_groups = { qa = { name = "rg-qa", location = "East US" } }
vnets           = { qa = { name = "vnet-qa", address_space = "10.20.0.0/16", resource_group_key = "qa" } }
subnets         = { qa = { name = "snet-qa", address_prefix = "10.20.1.0/24", resource_group_key = "qa", vnet_key = "qa" } }
nics            = { qa_vm = { name = "nic-qa-vm", resource_group_key = "qa", subnet_key = "qa", public_ip_key = "qa_vm" } }
public_ips      = { qa_vm = { name = "pip-qa-vm", resource_group_key = "qa" } }
nsgs = {
  qa = {
    name               = "nsg-qa"
    resource_group_key = "qa"
    rules = {
      ssh   = { name = "AllowSSH", priority = 100, protocol = "Tcp", destination_port_range = "22" }
      nginx = { name = "AllowHTTP", priority = 110, protocol = "Tcp", destination_port_range = "80" }
    }
  }
}
nsg_associations = { qa_vm = { nic_key = "qa_vm", nsg_key = "qa" } }
vms = {
  qa = {
    name               = "vm-qa"
    size               = "Standard_B1s"
    admin_username     = "azureuser"
    resource_group_key = "qa"
    nic_key            = "qa_vm"
    custom_data        = <<-EOT
      #!/bin/bash
      apt-get update
      apt-get install -y nginx
      systemctl enable --now nginx
    EOT
  }
}
