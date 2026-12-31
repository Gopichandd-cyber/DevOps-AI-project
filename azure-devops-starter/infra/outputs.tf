output "resource_group_name" {
  description = "Resource group name."
  value       = azurerm_resource_group.demo.name
}

output "storage_account_name" {
  description = "Storage account name."
  value       = azurerm_storage_account.demo.name
}
