output "vnet_name" {
  value = {
    for k, vnet in azurerm_virtual_network.Alfa : k => vnet.name
  }
}
