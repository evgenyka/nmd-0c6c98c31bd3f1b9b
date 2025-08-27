output "spoke_vpc_route_tables" {
  description = "Map of VPC IDs to their route tables"
  value       = { for k, v in aws_route_table.spoke_route_tables : k => v.id }
}

output "spoke_tgw_attachments" {
  description = "Map of VPC names to their TGW attachment IDs"
  value       = { for k, v in aws_ec2_transit_gateway_vpc_attachment.spoke_tgw_attachments : k => v.id }
}
