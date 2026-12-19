output "public_ip_ids" {
  value = { for k, ip in azurerm_public_ip.this : k => ip.id }
}
