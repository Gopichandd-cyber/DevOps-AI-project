variable "subscription_id" {
  description = "Azure subscription ID used only if you deploy this configuration."
  type        = string
  default     = "00000000-0000-0000-0000-000000000000"
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
  default     = "rg-devops-iac-demo"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "East US"
}

variable "storage_account_name" {
  description = "Globally unique 3-24 character lowercase storage account name."
  type        = string
  default     = "stdevopsdemo12345"

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Use 3-24 lowercase letters or numbers."
  }
}

variable "tags" {
  description = "Resource tags."
  type        = map(string)
  default = {
    environment = "demo"
    managed_by  = "terraform"
    project     = "azure-devops-starter"
  }
}
