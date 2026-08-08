output "public_ip_name" {
  value = {
    for k, pip in azurerm_public_ip.Alfa : k => pip.name
  }
}
