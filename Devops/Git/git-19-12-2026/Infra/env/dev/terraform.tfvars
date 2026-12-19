location = "East US"

resource_groups = {
  dev = {
    name     = "rg-dev"
    location = "East US"
  }
}

vnets = {
  dev = {
    name               = "vnet-dev"
    address_space      = "10.10.0.0/16"
    resource_group_key = "dev"
  }
}

subnets = {
  dev = {
    name               = "snet-dev"
    address_prefix     = "10.10.1.0/24"
    resource_group_key = "dev"
    vnet_key           = "dev"
  }
}

nics = {
  dev_vm = {
    name               = "nic-dev-vm"
    resource_group_key = "dev"
    subnet_key         = "dev"
    public_ip_key      = "dev_vm"
  }
}

public_ips = {
  dev_vm = {
    name               = "pip-dev-vm"
    resource_group_key = "dev"
  }
}

nsgs = {
  dev = {
    name               = "nsg-dev"
    resource_group_key = "dev"
    rules = {
      ssh = {
        name                   = "AllowSSH"
        priority               = 100
        protocol               = "Tcp"
        destination_port_range = "22"
      }
      nginx = {
        name                   = "AllowHTTP"
        priority               = 110
        protocol               = "Tcp"
        destination_port_range = "80"
      }
    }
  }
}

nsg_associations = {
  dev_vm = {
    nic_key = "dev_vm"
    nsg_key = "dev"
  }
}

vms = {
  dev = {
    name               = "vm-dev"
    size               = "Standard_B1s"
    admin_username     = "azureuser"
    resource_group_key = "dev"
    nic_key            = "dev_vm"
    custom_data        = <<-EOT
      #!/bin/bash
      apt-get update
      apt-get install -y nginx
      systemctl enable --now nginx
    EOT
  }
}
