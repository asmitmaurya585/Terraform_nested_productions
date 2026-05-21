resource "azurerm_resource_group" "asmitrg" {
  for_each = var.rgasmit

  name     = each.value.name
  location = each.value.location
}