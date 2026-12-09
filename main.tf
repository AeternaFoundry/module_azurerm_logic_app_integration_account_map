resource "azurerm_logic_app_integration_account_map" "logic_app_integration_account_maps" {
  for_each = var.logic_app_integration_account_maps

  content                  = each.value.content
  integration_account_name = each.value.integration_account_name
  map_type                 = each.value.map_type
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  metadata                 = each.value.metadata

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

