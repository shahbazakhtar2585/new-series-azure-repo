module "rg" {
  source = "../../modules/azurerm_resource_group"
  
  resource_group = {
  rg-0 = {
    rg_name = "rg-preprode-insiders"
    rg_location = "central india"
  }
 }
}

module "stg" {
  source = "../../modules/azurerm_storage_account"
  depends_on = [ module.rg ]

  storage_account = {
    sa1 = {
        stg_name = "distorageapp7866"
        sa_rg_name = "rg-preprode-insiders"
        sa_location = "central india"
        sa_account_tier = "Standard"
        sa_account_replication = "LRS"
    }
 }
}