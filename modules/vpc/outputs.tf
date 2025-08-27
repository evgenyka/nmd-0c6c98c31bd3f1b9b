output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.vpc.id
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = aws_vpc.vpc.arn
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.vpc.cidr_block
}

output "vpc_name" {
  description = "name the VPC"
  value       = var.vpc_name
}

output "subnet_ids" {
  description = "List of subnet IDs"
  value       = aws_subnet.subnets[*].id
}

output "az_subnet_ids" {
  description = "IDs of the first subnet in each unique availability zone"
  value       = [
    for az in distinct([
      for i in range(length(var.subnet_cidrs)) :
      var.availability_zones[i % length(var.availability_zones)]
    ]) :
    aws_subnet.subnets[
      [
        for i in range(length(var.subnet_cidrs)) : i
        if var.availability_zones[i % length(var.availability_zones)] == az
      ][0]
    ].id
  ]
}

output "subnet_arns" {
  description = "List of subnet ARNs"
  value       = aws_subnet.subnets[*].arn
}

output "subnet_cidr_blocks" {
  description = "List of subnet CIDR blocks"
  value       = aws_subnet.subnets[*].cidr_block
}

output "subnet_availability_zones" {
  description = "List of subnet availability zones"
  value       = aws_subnet.subnets[*].availability_zone
}
