output "resource_group_name" {
  description = "Existing Resource Group name"
  value       = data.azurerm_resource_group.existing.name
}

output "virtual_network_name" {
  description = "Created Virtual Network name"
  value       = azurerm_virtual_network.tf_vnet.name
}

output "virtual_network_id" {
  description = "Created Virtual Network ID"
  value       = azurerm_virtual_network.tf_vnet.id
}

output "subnet_id" {
  description = "Created Subnet ID"
  value       = azurerm_subnet.tf_subnet.id
}
