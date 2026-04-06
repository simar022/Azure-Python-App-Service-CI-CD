resource "azurerm_container_registry" "acr" {
  name                = "myfastapiacr"
  resource_group_name = var.resource_group
  location            = var.location
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_linux_web_app" "app" {
  name                = "fastapi-service"
  resource_group_name = var.resource_group
  location            = var.location
  service_plan_id     = azurerm_service_plan.plan.id

  site_config {
    container_registry_use_managed_identity = true
    application_stack {
      docker_image_name   = "fastapi-prod:latest"
      docker_registry_url = "https://${azurerm_container_registry.acr.login_server}"
    }
  }
}