resource "azurerm_subnet" "this" {
  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = var.resource_group_names[each.value.resource_group_key]
  virtual_network_name = var.vnet_names[each.value.vnet_key]
  address_prefixes     = [each.value.address_prefix]
}
