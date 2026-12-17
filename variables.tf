variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "Sunil_RG"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
  default     = "terraform-jenkins-vnet"
}
