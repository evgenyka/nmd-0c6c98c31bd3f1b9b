output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = module.vpc.vpc_arn
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr_block
}

output "vpc_name" {
  description = "name the VPC"
  value       = var.vpc_name
}

output "subnet_ids" {
  description = "List of subnet IDs"
  value       = module.vpc.subnet_ids
}

output "az_subnet_ids" {
  description = "IDs of the first subnet in each unique availability zone"
  value       = module.vpc.az_subnet_ids
}

output "subnet_arns" {
  description = "List of subnet ARNs"
  value       = module.vpc.subnet_arns
}

output "subnet_cidr_blocks" {
  description = "List of subnet CIDR blocks"
  value       = module.vpc.subnet_cidr_blocks
}

output "subnet_availability_zones" {
  description = "List of subnet availability zones"
  value       = module.vpc.subnet_availability_zones
}

