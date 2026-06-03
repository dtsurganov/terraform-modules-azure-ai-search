output "id" {
  value = azurerm_search_service.this.id
}


output "name" {
  value = azurerm_search_service.this.name
}


output "resource_group_name" {
  value = azurerm_search_service.this.resource_group_name
}


output "endpoint" {
  value = azurerm_search_service.this.endpoint
}


output "primary_key" {
  value     = azurerm_search_service.this.primary_key
  sensitive = true
}


output "secondary_key" {
  value     = azurerm_search_service.this.secondary_key
  sensitive = true
}


output "query_keys" {
  value     = azurerm_search_service.this.query_keys
  sensitive = true
}
