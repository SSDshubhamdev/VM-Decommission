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
 
variable "vm_ids" {
  description = "Map of VM IDs to protect"
  type        = map(string)
}
 
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}