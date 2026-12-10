nsg = {
  nsg1 = {
    name                = "acceptanceTestSecurityGroup1"
    location            = "East US"
    resource_group_name = "example-resources"

    security_rule = [{
        name                       = "test1"
        priority                   = 103
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }, {
        name                       = "test2"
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




vent = {
  vnet1 = {
    name                = "vnet1"
    location            = "East US"
    resource_group_name = "example-resources"
    address_prefixes    = ["10.0.1.0/24"]
    subnet = [{
        name             = "subnet1"
        address_prefixes = ["10.0.1.0/24"]
      }, {
        name             = "subnet2"
        address_prefixes = ["10.0.2.0/24"]
      }]
  }
}