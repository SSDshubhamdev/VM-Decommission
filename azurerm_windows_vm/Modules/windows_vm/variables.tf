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
 
variable "nic_ids" {
  description = "Map of NIC IDs"
  type        = map(string)
}
 
variable "source_image_ids" {
  description = "Map of source image IDs"
  type        = map(string)
}
 
variable "admin_password" {
  type      = string
  sensitive = true
}
 
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
 
variable "availability_set_id" {
  description = "Availablility Set ID enabled"
  type        = string
  default     = null
}
 
variable "create_new_as" {
  description = "Create a new availability set or use an existing one"
  type        = bool
  default     = false
}
 
variable "use_availability_set" {
  description = "Create a new availability set or use an existing one"
  type        = bool
  default     = false
}
 
variable "platform_fault_domain_count" {
  description = "Number of fault domains"
  type        = number
  default     = 2
}
 
variable "platform_update_domain_count" {
  description = "Number of update domains"
  type        = number
  default     = 5
}
 
variable "availability_set_name" {
  description = "Availability Set Name"
  type        = string
  default     = null
}