output "nic_name" {
  value = {
    for k, nic in azurerm_network_interface.Alfa : k => nic.name
  }
}
