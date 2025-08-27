variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

# Data for spokes
variable "spoke_vpcs" {
  description = "Spokes VPCs"
  type = list(object({
    vpc_id          = string
    vpc_cidr_block  = string
    vpc_name        = string
    subnet_ids      = list(string)
  }))
}

variable "subnet_ids" {
  description = "Spokes subnet Ids to attach to transit gateway"
  type        = list(string)
}

variable "inspection_vpc_cidr" {
  description = "CIDR block for the Inspection VPC"
  type        = string
  default     = "100.64.1.0/24"
}

variable "outbound_vpc_cidr" {
  description = "CIDR block for the Outbound VPC"
  type        = string
  default     = "100.64.2.0/24"
}

variable "inbound_vpc_cidr" {
  description = "CIDR block for the Inbound VPC"
  type        = string
  default     = "100.64.3.0/24"
}

variable "transit_gateway_name" {
  description = "Name of the Transit Gateway"
  type        = string
}

variable "default_route_table_association" {
  description = "Whether resource attachments are automatically associated with the default association route table"
  type        = string
  default     = "disable"
}

variable "default_route_table_propagation" {
  description = "Whether resource attachments automatically propagate routes to the default propagation route table"
  type        = string
  default     = "disable"
}

variable "auto_accept_shared_attachments" {
  description = "Whether resource attachment requests are automatically accepted"
  type        = string
  default     = "disable"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "global_tags" {
  description = "Tags to apply to AWS provider"
  type        = map(string)
  default     = {}
}