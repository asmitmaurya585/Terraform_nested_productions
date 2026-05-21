resource "azurerm_storage_container" "asmitcontainer" {
  for_each = var.contasmit

  name                  = each.value.name
  storage_account_name  = azurerm_storage_account.asmitstorage[each.value.stg_key].name
  container_access_type = each.value.container_access_type
}