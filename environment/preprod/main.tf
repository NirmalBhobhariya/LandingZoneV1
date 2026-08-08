module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  rg     = var.rg
}
module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_virtual_network"
  vnet       = var.vnet
}
module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../modules/azurerm_subnet"
  snet       = var.snet
}
module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_public_ip"
  pip        = var.pip
}
module "network_security_group" {
  depends_on = [module.resource_group]
  source     = "../../modules/azurerm_network_security_group"
  nsg        = var.nsg
}
module "network_interface" {
  depends_on = [module.subnet]
  source     = "../../modules/azurerm_network_interface"
  nic        = var.nic
}
module "virtual_machine" {
  depends_on = [module.network_interface]
  source     = "../../modules/azurerm_virtual_machine"
  vm         = var.vm
}
