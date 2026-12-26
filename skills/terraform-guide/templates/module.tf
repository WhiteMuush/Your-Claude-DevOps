terraform {
  required_version = ">= 1.11"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

variable "name" {
  description = "Short application name, used in resource names."
  type        = string
}

variable "environment" {
  description = "Target environment."
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Use dev, staging or prod."
  }
}

variable "resource_group" {
  description = "Resource group that receives the application."
  type = object({
    name     = string
    location = string
  })
}

resource "azurerm_service_plan" "this" {
  name                = "plan-${var.name}-${var.environment}"
  resource_group_name = var.resource_group.name
  location            = var.resource_group.location
  os_type             = "Linux"
  sku_name            = var.environment == "prod" ? "P1v3" : "B1"
}

resource "azurerm_linux_web_app" "this" {
  name                = "app-${var.name}-${var.environment}"
  resource_group_name = var.resource_group.name
  location            = var.resource_group.location
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true

  identity {
    type = "SystemAssigned"
  }

  site_config {
    minimum_tls_version = "1.2"
    application_stack {
      dotnet_version = "10.0"
    }
  }
}

output "principal_id" {
  description = "Identity to grant access to."
  value       = azurerm_linux_web_app.this.identity[0].principal_id
}
