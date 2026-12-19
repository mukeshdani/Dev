resource "azurerm_virtual_network" "this" {
  for_each = var.vnets

  name                = each.value.name
  address_space       = [each.value.address_space]
  location            = var.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
}
