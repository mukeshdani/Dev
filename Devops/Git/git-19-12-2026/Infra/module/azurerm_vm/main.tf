resource "azurerm_linux_virtual_machine" "this" {
  for_each = var.vms

  name                            = each.value.name
  resource_group_name             = var.resource_group_names[each.value.resource_group_key]
  location                        = var.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [var.nic_ids[each.value.nic_key]]
  custom_data                     = try(base64encode(each.value.custom_data), null)

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
