# Create the hub resources
module "hub" {
  source = "./hub"

  aws_region = var.aws_region
  transit_gateway_name = var.transit_gateway_name
  inspection_vpc_cidr = var.inspection_vpc_cidr
  outbound_vpc_cidr = var.outbound_vpc_cidr
  inbound_vpc_cidr = var.inbound_vpc_cidr
  default_route_table_association = var.default_route_table_association
  default_route_table_propagation = var.default_route_table_propagation
  auto_accept_shared_attachments = var.auto_accept_shared_attachments
  tags = var.tags
}

# Create the spoke resources
module "spokes" {
  source = "./spokes"

  transit_gateway_id = module.hub.transit_gateway_id
  inspected_route_table_id = module.hub.inspected_route_table_id
  uninspected_route_table_id = module.hub.uninspected_route_table_id
  outbound_public_route_table_id = module.hub.outbound_public_route_table_id

  spoke_vpcs = var.spoke_vpcs
  subnet_ids = var.subnet_ids
  tags = var.tags
}
