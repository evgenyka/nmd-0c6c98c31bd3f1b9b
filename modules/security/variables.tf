variable "vpc_id" {
  description = "ID of the VPC where security groups will be created"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC for tagging purposes"
  type        = string
}

variable "tags" {
  description = "Tags to apply to security groups"
  type        = map(string)
  default     = {}
}

# Security Group Definitions
variable "security_groups" {
  description = "Security group configurations"
  type = map(object({
    name        = string
    description = string
    tags        = optional(map(string), {})
  }))
}

variable "network_definitions" {
  description = "Network CIDR definitions for security rules"
  type        = map(string)
  default     = {}
}

# Rule Templates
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
}