variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name for the VPC"
  type        = string
}

variable "subnet_cidrs" {
  description = "List of CIDR blocks for subnets"
  type        = list(string)
}

variable "subnet_names" {
  description = "List of names for subnets"
  type        = list(string)
  default     = []
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC"
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "map_public_ip_on_launch" {
  description = "Map public IP on launch for subnets"
  type        = bool
  default     = false
}

variable "vpc_tags" {
  description = "Tags to apply to VPC resources"
  type        = map(string)
  default     = {}
}

variable "security_tags" {
  description = "Tags to apply to security resources"
  type        = map(string)
  default     = {}
}

variable "security_groups" {
  description = "Security group configurations"
  type = map(object({
    name        = string
    description = string
    tags        = optional(map(string), {})
  }))
  default = {}
}

variable "rule_templates" {
  description = "Security rule templates"
  type = map(object({
    security_groups = list(string)
    direction      = string
    protocol       = string
    from_port      = number
    to_port        = number
    targets        = list(string)
    description    = string
    enabled        = optional(bool, true)
  }))
  default = {}
}

variable "network_definitions" {
  description = "Network CIDR definitions for security rules"
  type        = map(string)
  default     = {}
}

variable "global_tags" {
  description = "Tags to apply to AWS provider"
  type        = map(string)
  default     = {}
}