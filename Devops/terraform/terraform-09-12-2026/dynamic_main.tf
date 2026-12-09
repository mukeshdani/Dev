# provider "azurerm" {
#   features {}
# }

# resource "azurerm_resource_group" "example" {
#   name     = "example-resources"
#   location = "East US"
# }

# variable "nsg" {}

# variable "vent" {}
# resource "azurerm_virtual_network" "example" {
#   for_each            = var.vent
#   depends_on          = [azurerm_resource_group.example]
#   name                = each.value.name
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name
#   address_space       = each.value.address_prefixes
#   dns_servers         = ["10.0.0.4", "10.0.0.5"]

#   dynamic "subnet" {
#     for_each = each.value.subnet
#     content {
#       name             = subnet.value.name
#       address_prefixes = subnet.value.address_prefixes
#     }
#   }


# }



# resource "azurerm_network_security_group" "example" {
#   for_each            = var.nsg
#   depends_on          = [azurerm_resource_group.example]
#   name                = each.value.name
#   location            = each.value.location
#   resource_group_name = each.value.resource_group_name

#    dynamic "security_rule"  {
#       for_each = each.value.security_rule
#       content {
#       name                       = security_rule.value.name
#       priority                   = security_rule.value.priority
#       direction                  = security_rule.value.direction
#       access                     = security_rule.value.access
#       protocol                   = security_rule.value.protocol
#       source_port_range          = security_rule.value.source_port_range
#       destination_port_range     = security_rule.value.destination_port_range
#       source_address_prefix      = security_rule.value.source_address_prefix
#       destination_address_prefix = security_rule.value.destination_address_prefix
#       }
#     }
#   }
