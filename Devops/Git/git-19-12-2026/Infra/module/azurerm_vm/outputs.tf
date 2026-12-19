output "vm_ids" {
  value = { for k, vm in azurerm_linux_virtual_machine.this : k => vm.id }
}
