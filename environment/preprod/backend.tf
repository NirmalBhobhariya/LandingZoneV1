terraform {
  backend "azurerm" {                                             # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "fda2984b-949f-40a2-9aa2-63a39cd535ea" # Can also be set via `ARM_TENANT_ID` environment variable. Azure CLI will fallback to use the connected tenant ID if not supplied.
    storage_account_name = "alfabackend007"                       # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "tfstate"                              # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "preprod.terraform.tfstate"            # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
}