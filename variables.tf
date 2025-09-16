variable "prefix" {
  type        = string
  default     = "isa"
  description = "The prefix which should be used for all resources in this example"
}

variable "location" {
  type        = string
  default     = "eastus"
  description = "The Azure Region in which all resources should be created."
}

variable "admin_username" {
  type        = string
  default     = "usuario"
  description = "The admin username for the VM being created."
}

variable "admin_password" {
  type        = string
  default     = "Apolo221004**"
  description = "The password for the VM being created."
}
