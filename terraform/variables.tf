variable "resource_group" {
  description = "Name of the Azure Resource Group"
  default     = "fastapi-deployment-rg"
}

variable "location" {
  description = "Azure region to deploy resources"
  default     = "East US"
}

variable "app_name" {
  description = "Unique name for the Web App"
  default     = "fastapi-container-service"
}

variable "acr_name" {
  description = "Name of the Container Registry (must be unique globally)"
  default     = "fastapiprodregistry"
}