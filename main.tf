resource "azurerm_search_service" "this" {
  name                = var.name
  resource_group_name = local.resource_group_name
  location            = local.location
  tags                = local.tags

  sku             = var.sku
  partition_count = var.partition_count
  replica_count   = var.replica_count

  public_network_access_enabled = var.public_network_access_enabled

  local_authentication_enabled = var.local_authentication_enabled
  authentication_failure_mode  = var.local_authentication_enabled ? var.authentication_failure_mode : null

  semantic_search_sku = var.semantic_search_sku


  lifecycle {
    precondition {
      condition     = local.resource_group_name != null
      error_message = "Provide either 'resource_group_name' or 'resource_group.name'."
    }
    precondition {
      condition     = local.location != null
      error_message = "Provide either 'location' or 'resource_group.location'."
    }
  }
}
