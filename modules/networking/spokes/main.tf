# Spokes module - creates route tables and TGW attachments for spoke VPCs

# Create route tables for each spoke VPC
resource "aws_route_table" "spoke_route_tables" {
  for_each = { for idx, vpc in var.spoke_vpcs : idx => vpc }

  vpc_id = each.value.vpc_id
  tags = merge(
    {
      Name = "Route Table for VPC ${each.value.vpc_name}"
    },
    var.tags
  )
}

# Create TGW attachments for each spoke VPC
resource "aws_ec2_transit_gateway_vpc_attachment" "spoke_tgw_attachments" {
  for_each = { for idx, vpc in local.vpc_subnets_mapping : idx => vpc }

  appliance_mode_support = "disable"
  subnet_ids             = each.value.subnet_ids
  transit_gateway_id     = var.transit_gateway_id
  vpc_id                 = each.value.vpc_id

  tags = merge(
    {
      Name = "Transit gateway VPC Attachment ${each.value.vpc_name}"
    },
    var.tags
  )
}

# Create default routes to TGW for each spoke VPC
resource "aws_route" "spoke_default_routes" {
  for_each = { for idx, vpc in var.spoke_vpcs : idx => vpc }

  destination_cidr_block = "0.0.0.0/0"
  route_table_id         = aws_route_table.spoke_route_tables[each.key].id
  transit_gateway_id     = var.transit_gateway_id
}

# Associate route tables with subnets
resource "aws_route_table_association" "spoke_rt_associations" {
  for_each = { for idx, subnet_to_vpc in local.subnet_to_vpc_mapping : idx => subnet_to_vpc }

  route_table_id = aws_route_table.spoke_route_tables[each.value.vpc_idx].id
  subnet_id      = each.value.subnet_id
}

# Associate TGW attachments with uninspected route table
resource "aws_ec2_transit_gateway_route_table_association" "spoke_tgw_rt_associations" {
  for_each = { for idx, vpc in var.spoke_vpcs : idx => vpc }

  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.spoke_tgw_attachments[each.key].id
  transit_gateway_route_table_id = var.uninspected_route_table_id
}

# Propagate routes to inspected route table
resource "aws_ec2_transit_gateway_route_table_propagation" "spoke_tgw_rt_propagations" {
  for_each = { for idx, vpc in var.spoke_vpcs : idx => vpc }

  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.spoke_tgw_attachments[each.key].id
  transit_gateway_route_table_id = var.inspected_route_table_id
}

# Create routes from outbound public route table to spoke VPCs
resource "aws_route" "outbound_to_spoke_routes" {
  for_each = { for idx, vpc in var.spoke_vpcs : idx => vpc }

  destination_cidr_block = each.value.vpc_cidr_block
  route_table_id         = var.outbound_public_route_table_id
  transit_gateway_id     = var.transit_gateway_id
}
