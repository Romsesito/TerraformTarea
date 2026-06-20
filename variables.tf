variable "azure_region" {
  description = "Azure region where the infrastructure will be deployed."
  type        = string
  default     = "chilecentral"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group."
  type        = string
  default     = "rg-techustart-dev"
}

variable "project_name" {
  description = "Prefix used to identify and name all project resources."
  type        = string
  default     = "techustart-dev"
}

variable "vnet_address_space" {
  description = "IP address range assigned to the virtual network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_prefix" {
  description = "IP address range for the main subnet."
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

# Least privilege: only open ports strictly required by the application.
variable "http_port" {
  description = "Inbound port allowed in the network security group."
  type        = number
  default     = 80
}

variable "vm_size" {
  description = "Azure virtual machine SKU."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "admin_username" {
  description = "Administrator username for the virtual machine."
  type        = string
  default     = "azureuser"
}

# Never hardcode this value. Pass it via environment variable TF_VAR_admin_password
# or a secrets manager. It is marked sensitive so Terraform will not print it.
variable "admin_password" {
  description = "Administrator password for the virtual machine."
  type        = string
  sensitive   = true
}

# Add Name tags to main resources for easy identification in the cloud console.
variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default = {
    Name        = "techustart-dev"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}