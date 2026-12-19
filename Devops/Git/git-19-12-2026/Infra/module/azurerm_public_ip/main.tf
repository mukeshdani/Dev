resource "azurerm_public_ip" "this" {
  for_each = var.public_ips

  name                = each.value.name
  resource_group_name = var.resource_group_names[each.value.resource_group_key]
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}
