output "public_ip_address" {
  description = "Public IP address assigned to the virtual machine."
  value       = module.network.public_ip_address
}

output "resource_group_name" {
  description = "Name of the Azure resource group created."
  value       = module.network.resource_group_name
}

output "vm_name" {
  description = "Name of the deployed Linux virtual machine."
  value       = module.linux_vm.vm_name
}