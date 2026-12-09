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
 
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
 
variable "disk_size_gb" {
  type    = number
  default = 50
}
 
variable "vm_ids" {
  type        = map(string)
  description = "A map of VM names to their respective Azure Resource IDs"
}