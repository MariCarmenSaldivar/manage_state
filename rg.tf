resource "azurerm_resource_group" "example" {
  name     = "csdemo-servicebus-topic"
  location = "West Europe"
}

# # resource "azurerm_servicebus_namespace" "example" {
# #   name                = "csdemo-servicebus-namespace"
# #   location            = azurerm_resource_group.example.location
# #   resource_group_name = azurerm_resource_group.example.name
# #   sku                 = "Standard"

# #   tags = {
# #     source = "terraform"
# #   }
# # }

resource "azurerm_servicebus_topic" "example" {
  name         = "csdemo_servicebus_topic"
  namespace_id = "/subscriptions/83f6614d-e618-4d1e-958f-2732e1e72ea5/resourceGroups/csdemo-servicebus-topic/providers/Microsoft.ServiceBus/namespaces/csdemo-servicebus-namespace"

  partitioning_enabled = true
}