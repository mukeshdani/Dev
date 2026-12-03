provider "azurerm" {
  features {
    
  }
}

resource "azurerm_key_vault_secret" "username" {
  name         = "vm-username"
  value        = "adminuser"
  key_vault_id = azurerm_key_vault.example.id
}

resource "azurerm_key_vault_secret" "password" {
  name         = "vm-password"
  value        = "P@ssw0rd1234!"
  key_vault_id = azurerm_key_vault.example.id
}

resource "azurerm_virtual_machine" "main" {
  name                  = "db-vm"
  location              = azurerm_resource_group.example.location
  resource_group_name   = azurerm_resource_group.example.name
  network_interface_ids = [azurerm_network_interface.main.id]
  vm_size               = "Standard_DS1_v2"
  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = azurerm_key_vault_secret.username.value
    admin_password = azurerm_key_vault_secret.password.value
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }
  tags = {
    environment = "staging"
  }
    lifecycle {
    replace_triggered_by = [
      azurerm_key_vault_secret.username,
      azurerm_key_vault_secret.password
    ]
  }
}