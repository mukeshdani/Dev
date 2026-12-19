output "vnet_ids" {
  value = { for k, vnet in azurerm_virtual_network.this : k => vnet.id }
}

output "vnet_names" {
  value = { for k, vnet in azurerm_virtual_network.this : k => vnet.name }
}
