output "subnet_name" {
  value = {
    for k, subnet in azurerm_sub.Alfa : k => subnet.name
  }
}
