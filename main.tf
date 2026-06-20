# Run 'terraform fmt' before committing to align and standardize syntax.
# Run 'terraform validate' to catch structural errors before deploying.

terraform {
  # Version locking: pin versions to prevent failures from automatic updates.
  required_version = "~> 1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  # Never write credentials (client_id, client_secret, etc.) in .tf files.
  # Use environment variables: ARM_CLIENT_ID, ARM_CLIENT_SECRET,
  # ARM_SUBSCRIPTION_ID, ARM_TENANT_ID
  features {}
}

module "network" {
  source = "./modules/network"

  location            = var.azure_region
  resource_group_name = var.resource_group_name
  project_name        = var.project_name
  address_space       = var.vnet_address_space
  subnet_prefix       = var.subnet_prefix
  http_port           = var.http_port
}

module "linux_vm" {
  source = "./modules/linux_vm"

  location             = module.network.location
  resource_group_name  = module.network.resource_group_name
  project_name         = var.project_name
  vm_size              = var.vm_size
  admin_username       = var.admin_username
  admin_password       = var.admin_password
  network_interface_id = module.network.network_interface_id
}