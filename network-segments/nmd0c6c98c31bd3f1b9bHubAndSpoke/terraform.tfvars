aws_region = "eu-west-1"
# VPC Configuration
transit_gateway_name            = "transit gateway"
default_route_table_association = "disable"
default_route_table_propagation = "disable"
auto_accept_shared_attachments  = "disable"
inspection_vpc_cidr             = "100.64.1.0/24"
outbound_vpc_cidr               = "100.64.2.0/24"
inbound_vpc_cidr                = "100.64.3.0/24"
global_tags                     = {
 "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
 "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
 "CreatedBy" = "AWSApplicationMigrationService",
}

# Spokes Configuration
subnet_ids = flatten([
 module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624.az_subnet_ids,
 module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba.az_subnet_ids,
 module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74.az_subnet_ids,
 module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236.az_subnet_ids,
 module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659.az_subnet_ids,
])

spoke_vpcs = [
 {
  vpc_id         = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624.vpc_id
  vpc_cidr_block = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624.vpc_cidr_block
  vpc_name       = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624.vpc_name
  subnet_ids     = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624.subnet_ids
 },
 {
  vpc_id         = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba.vpc_id
  vpc_cidr_block = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba.vpc_cidr_block
  vpc_name       = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba.vpc_name
  subnet_ids     = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba.subnet_ids
 },
 {
  vpc_id         = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74.vpc_id
  vpc_cidr_block = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74.vpc_cidr_block
  vpc_name       = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74.vpc_name
  subnet_ids     = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74.subnet_ids
 },
 {
  vpc_id         = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236.vpc_id
  vpc_cidr_block = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236.vpc_cidr_block
  vpc_name       = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236.vpc_name
  subnet_ids     = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236.subnet_ids
 },
 {
  vpc_id         = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659.vpc_id
  vpc_cidr_block = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659.vpc_cidr_block
  vpc_name       = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659.vpc_name
  subnet_ids     = module.nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659.subnet_ids
 },
]
