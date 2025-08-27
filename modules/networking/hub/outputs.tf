output "transit_gateway_id" {
  description = "ID of the Transit Gateway"
  value       = aws_ec2_transit_gateway.tgw.id
}

output "inspected_route_table_id" {
  description = "ID of the Inspected Transit Gateway Route Table"
  value       = aws_ec2_transit_gateway_route_table.inspected_rt.id
}

output "uninspected_route_table_id" {
  description = "ID of the Uninspected Transit Gateway Route Table"
  value       = aws_ec2_transit_gateway_route_table.uninspected_rt.id
}

output "outbound_public_route_table_id" {
  description = "ID of the outbound Route Table"
  value       = aws_route_table.outbound_public_rt.id
}

output "inspection_vpc_id" {
  description = "ID of the Inspection VPC"
  value       = aws_vpc.inspection_vpc.id
}

output "outbound_vpc_id" {
  description = "ID of the Outbound VPC"
  value       = aws_vpc.outbound_vpc.id
}

output "inbound_vpc_id" {
  description = "ID of the Inbound VPC"
  value       = aws_vpc.inbound_vpc.id
}
