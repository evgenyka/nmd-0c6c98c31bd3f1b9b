output "transit_gateway_id" {
  description = "ID of the Transit Gateway"
  value       = module.networking.transit_gateway_id
}

output "inspection_vpc_id" {
  description = "ID of the Inspection VPC"
  value       = module.networking.inspection_vpc_id
}

output "outbound_vpc_id" {
  description = "ID of the Outbound VPC"
  value       = module.networking.outbound_vpc_id
}

output "inbound_vpc_id" {
  description = "ID of the Inbound VPC"
  value       = module.networking.inbound_vpc_id
}
