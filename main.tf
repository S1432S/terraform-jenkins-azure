resource "azurerm_resource_group" "tf_rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "tf_vnet" {
  name                = var.vnet_name
  location            = azurerm_resource_group.tf_rg.location
  resource_group_name = azurerm_resource_group.tf_rg.name
  address_space       = ["10.100.0.0/16"]
}

resource "azurerm_subnet" "tf_subnet" {
  name                 = "terraform-jenkins-subnet"
  resource_group_name  = azurerm_resource_group.tf_rg.name
  virtual_network_name = azurerm_virtual_network.tf_vnet.name
  address_prefixes     = ["10.100.1.0/24"]
}
