# resources from Hub
variable "transit_gateway_id" {
  description = "ID of the Transit Gateway"
  type        = string
}

variable "inspected_route_table_id" {
  description = "ID of the Inspected Transit Gateway Route Table"
  type        = string
}

variable "uninspected_route_table_id" {
  description = "ID of the Uninspected Transit Gateway Route Table"
  type        = string
}

variable "outbound_public_route_table_id" {
  description = "ID of the Outbound Public Route Table"
  type        = string
}

# Data for spokes
variable "spoke_vpcs" {
  description = "Spokes VPCs"
  type = list(object({
    vpc_id         = string
    vpc_cidr_block = string
    vpc_name       = string
    subnet_ids     = list(string)

  }))
}

variable "subnet_ids" {
  description = "Spokes subnet Ids to attach to transit gateway"
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
