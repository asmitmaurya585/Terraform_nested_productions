resource "azurerm_storage_account" "asmitstorage" {
  for_each = var.stgasmit

  name                     = each.value.name
  resource_group_name      = azurerm_resource_group.asmitrg[each.value.rg_key].name
  location                 = azurerm_resource_group.asmitrg[each.value.rg_key].location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}