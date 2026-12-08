nsg = {
  nsg1 = {
    name                = "acceptanceTestSecurityGroup1"
    location            = "East US"
    resource_group_name = "example-resources"

    security_rule = [
      {
        name                       = "test127"
        priority                   = 103
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        }, {
        name                       = "test126"
        priority                   = 104
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
    }]
  }
}