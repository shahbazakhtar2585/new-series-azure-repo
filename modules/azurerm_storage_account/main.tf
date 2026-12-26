resource "azurerm_storage_account" "stg" {
    for_each = var.storage_account
        name = each.value.stg_name
        resource_group_name = each.value.sa_rg_name
        location = each.value.sa_location
        account_tier = each.value.sa_account_tier
        account_replication_type = each.value.sa_account_replication
}