variable "resource_group_name" { type = string }
variable "location" { type = string, default = "australiaeast" }
variable "storage_account_name" { type = string }

resource "azurerm_resource_group" "retail" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "retail" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.retail.name
  location                 = azurerm_resource_group.retail.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  min_tls_version          = "TLS1_2"
}

resource "azurerm_storage_container" "bronze" {
  name                  = "bronze"
  storage_account_name  = azurerm_storage_account.retail.name
  container_access_type = "private"
}
