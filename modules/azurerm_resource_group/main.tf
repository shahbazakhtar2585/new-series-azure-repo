resource "azurerm_resource_group" "example" {
  for_each = var.resource_group

  name = each.value.rg_name
  location = each.value.rg_location
}