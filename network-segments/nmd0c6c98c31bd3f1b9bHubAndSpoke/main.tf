module "networking" {
  source = "../../modules/networking"

  aws_region = var.aws_region
  transit_gateway_name = var.transit_gateway_name
  inspection_vpc_cidr = var.inspection_vpc_cidr
  outbound_vpc_cidr = var.outbound_vpc_cidr
  inbound_vpc_cidr = var.inbound_vpc_cidr
  default_route_table_association = var.default_route_table_association
  default_route_table_propagation = var.default_route_table_propagation
  auto_accept_shared_attachments = var.auto_accept_shared_attachments
  spoke_vpcs = var.spoke_vpcs
  subnet_ids = var.subnet_ids

  tags = var.tags
}
