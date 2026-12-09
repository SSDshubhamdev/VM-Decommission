variable "vm_configs" {
  description = "Map of VM configurations"
  type        = map(any)
}
 
variable "location" {
  description = "Azure region"
  type        = string
}
 
variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}
 
variable "subnet_id" {
  description = "Subnet ID for the NIC"
  type        = string
}
 
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}