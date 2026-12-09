variable "vm_configs" {
  description = "VM configuration map"
  type        = map(any)
}

variable "vm_ids" {
  description = "VM ID map"
  type        = map(string)
}

variable "resource_group_name" {
  description = "Resource group containing the VM and Key Vault"
  type        = string
}

variable "kv_name" {
  description = "Personal Key Vault name"
  type        = string
}

variable "domain_join_secret_name" {
  description = "Key Vault secret containing the domain-join password"
  type        = string
}

variable "domain_name" {
  description = "Microsoft Entra Domain Services managed domain"
  type        = string
}

variable "domain_join_user" {
  description = "Dedicated account permitted to join VMs to the domain"
  type        = string
}

variable "tags" {
  description = "Tags to apply to the VM extension"
  type        = map(string)
  default     = {}
}