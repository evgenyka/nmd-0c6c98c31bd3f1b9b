locals {
  # subnet IDs to its VPC.
  subnet_to_vpc_mapping = flatten([
    for vpc_idx, spoke_vpc in var.spoke_vpcs : [
      for subnet_id in spoke_vpc.subnet_ids : {
        vpc_id    = spoke_vpc.vpc_id
        vpc_idx   = vpc_idx
        subnet_id = subnet_id
      }
    ]
  ])

  # Map VPC to subnet IDs for TGW attachment
  vpc_subnets_mapping = [
    for spoke_vpc in var.spoke_vpcs : {
      vpc_id     = spoke_vpc.vpc_id
      vpc_name   = spoke_vpc.vpc_name
      subnet_ids = [for subnet_id in spoke_vpc.subnet_ids : subnet_id if contains(var.subnet_ids, subnet_id)]
    }
  ]
}
