resource "azurerm_network_interface" "this" {
  for_each = var.nics

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_names[each.value.resource_group_key]

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[each.value.subnet_key]
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = each.value.public_ip_key != null ? var.public_ip_ids[each.value.public_ip_key] : null
  }
}
