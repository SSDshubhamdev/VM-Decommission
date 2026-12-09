variable "vm_configs" {
  description = "Map of VM configurations"
  type        = map(any)
}
 
variable "vm_ids" {
  description = "Map of VM IDs"
  type        = map(string)
}
 
variable "dcr_ids" {
  description = "Map of Data Collection Rule IDs"
  type        = map(string)
}
 
variable "dce_ids" {
  description = "Map of Data Collection Endpoint IDs"
  type        = map(string)
}
 
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}