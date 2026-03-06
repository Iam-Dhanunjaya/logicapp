resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_logic_app_workflow" "logicapp" {
  name                = var.logic_app_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = "dev"
  }
}

resource "azurerm_logic_app_trigger_http_request" "trigger" {
  name         = "http-trigger"
  logic_app_id = azurerm_logic_app_workflow.logicapp.id

  schema = <<SCHEMA
{
  "type": "object",
  "properties": {
    "message": {
      "type": "string"
    }
  }
}
SCHEMA
}

resource "azurerm_logic_app_action_http" "action" {
  name         = "http-action"
  logic_app_id = azurerm_logic_app_workflow.logicapp.id
  method       = "GET"
  uri          = "https://www.microsoft.com"
}