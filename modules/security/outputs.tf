# Security Group Outputs
output "security_group_ids" {
  description = "Map of security group names to their IDs"
  value = {
    for sg_key, sg in aws_security_group.sg :
    sg_key => sg.id
  }
}

output "security_group_arns" {
  description = "Map of security group names to their ARNs"
  value = {
    for sg_key, sg in aws_security_group.sg :
    sg_key => sg.arn
  }
}

output "security_groups" {
  description = "Complete security group objects"
  value = aws_security_group.sg
}

# Individual Security Group Outputs for easy reference
output "global_rules_sg_id" {
  description = "ID of the global rules security group"
  value       = try(aws_security_group.sg["global_rules"].id, null)
}

# Rule Details for Debugging
output "expanded_rules_count" {
  description = "Total number of expanded rules"
  value       = length(local.expanded_rules)
}

output "ingress_rules_count" {
  description = "Number of ingress rules"
  value       = length(local.ingress_rules)
}

output "egress_rules_count" {
  description = "Number of egress rules"
  value       = length(local.egress_rules)
}
