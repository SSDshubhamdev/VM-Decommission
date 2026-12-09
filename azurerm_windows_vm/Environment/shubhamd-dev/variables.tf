variable "subscription_id" {
  description = "Main subscription ID"
  type        = string
}
 
variable "image_subscription_id" {
  description = "Subscription ID for shared image gallery"
  type        = string
}
 
variable "law_subscription_id" {
  description = "Subscription ID for Log Analytics Workspace"
  type        = string
}
 
variable "shared_image_gallery_name" {
  description = "Name of the shared image gallery"
  type        = string
  default     = "SHAREDIMAGEGALLERY"
}
 
variable "shared_image_rg_name" {
  description = "Resource group name for shared image gallery"
  type        = string
  default     = "ImgGUSEast2-rg"
}
 
variable "kv_name" {
  description = "Personal Key Vault name; it must exist in the VM resource group"
  type        = string
}

variable "domain_name" {
  description = "Microsoft Entra Domain Services managed domain"
  type        = string
  default     = "shubhamdev098gmail.onmicrosoft.com"
}

variable "domain_join_user" {
  description = "Dedicated account permitted to join VMs to the managed domain"
  type        = string
}

variable "domain_join_secret_name" {
  description = "Key Vault secret containing the domain-join account password"
  type        = string
  default     = "domainvm-testing"
}
 
variable "windows_vms" {
  description = "Map of Windows VM configurations"
  type        = map(any)
}
 
variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
 
    ManagedBy = "Terraform"
  }
}
 
variable "dce_rgname" {
  description = "Resource group name for data collection endpoint"
  type        = string
  default     = "CISAUTOMATIONUK-RG"
}
 
variable "dcr_rgname" {
  description = "Resource group name for data collection rules"
  type        = string
  default     = "CISAUTOMATIONUK-RG"
}
 