output "nsg_name" {
  value = {
    for k, nsg in azurerm_network_security_group.Alfa : k => nsg.name
  }
}
