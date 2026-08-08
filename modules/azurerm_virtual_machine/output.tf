output "vm_name" {
  value = {
    for k, vm in var.vm : k => vm.name
  }
}