module "nmd0c6c98c31bd3f1b9bHubAndSpoke" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9bHubAndSpoke"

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
 
}

module "nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9binfratier1scgwsegments172200100023353c8dc8vpc122c2bba"

 aws_region = "eu-west-1"
 # VPC Configuration
 vpc_cidr             = "172.200.100.0/23"
 vpc_name             = "/infra/tier-1s/cgw/segments-172.200.100.0/23"
 enable_dns_hostnames = true
 enable_dns_support   = true
 global_tags          = {
  "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
  "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
  "CreatedBy" = "AWSApplicationMigrationService",
 }
 
 # Subnet Configuration
 subnet_cidrs = [
  "172.200.100.0/23", # /infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-2-172.200.100.0/23
 ]
 
 subnet_names = [
  "/infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-2-172.200.100.0/23",
 ]
 
 availability_zones = [
  "eu-west-1b",
 ]
 
 map_public_ip_on_launch = false
 
 vpc_tags = {
  Name = "/infra/tier-1s/cgw/segments-172.200.100.0/23"
 }
 
 # Security Configuration
 security_groups = {
  "global_rules" = {
    name        = "Global Rules"
    description = "Generated using: AlphaSDDC-Internet-Access-Inbound, AlphaSDDC-Internet-Access-Outbound, ESXi Outbound Rule, Lab-Alpha-HCX-Inbound, Lab-Alpha-HCX-Outbound, Lab-AlphaNSXManager-Outbound, Lab-NativeIntegrations-Internet-Access, Lab1-Managed-Inbound-Rule-1, L"
    tags        = {}
  },
  "global_rules___all_traffic" = {
    name        = "Global Rules - all traffic"
    description = "Generated using: AlphaSDDC-Internet-Access-Inbound, AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
    tags        = {}
  },
 }
 
 network_definitions = {
  "internet" = "0.0.0.0/0",
  "private_host_10_102_3_24" = "10.102.3.24/32",
  "private_host_10_7_9_131" = "10.7.9.131/32",
  "private_host_10_7_9_134" = "10.7.9.134/32",
  "private_host_10_7_9_196" = "10.7.9.196/32",
  "private_host_10_7_9_217" = "10.7.9.217/32",
  "private_host_172_30_224_4" = "172.30.224.4/32",
  "private_host_192_168_80_109" = "192.168.80.109/32",
  "private_host_192_168_80_131" = "192.168.80.131/32",
  "private_host_192_168_80_199" = "192.168.80.199/32",
  "private_host_192_168_80_50" = "192.168.80.50/32",
  "private_host_192_168_80_52" = "192.168.80.52/32",
  "private_host_192_168_80_97" = "192.168.80.97/32",
  "private_net_10_10_0_0" = "10.10.0.0/15",
  "private_net_10_1_10_0" = "10.1.10.0/24",
  "private_net_10_1_20_0" = "10.1.20.0/24",
  "private_net_10_1_30_0" = "10.1.30.0/24",
  "private_net_10_200_0_0" = "10.200.0.0/16",
  "private_net_10_7_8_0" = "10.7.8.0/23",
  "private_net_10_7_8_32" = "10.7.8.32/27",
  "private_net_10_7_8_64" = "10.7.8.64/27",
  "private_net_10_7_9_132" = "10.7.9.132/31",
  "private_net_172_17_0_0" = "172.17.0.0/16",
  "private_net_172_200_100_0" = "172.200.100.0/23",
  "private_net_172_20_10_0" = "172.20.10.0/24",
  "private_net_192_168_101_0" = "192.168.101.0/24",
  "private_net_192_168_104_0" = "192.168.104.0/24",
  "private_net_192_168_105_0" = "192.168.105.0/24",
  "private_net_192_168_106_0" = "192.168.106.0/23",
  "private_net_192_168_251_0" = "192.168.251.0/24",
  "private_net_192_168_70_0" = "192.168.70.0/24",
  "private_net_192_168_79_0" = "192.168.79.0/24",
  "private_net_192_168_80_0" = "192.168.80.0/24",
 }
 
 rule_templates = {
  "rule_1" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-1, Lab1-Managed-Inbound-Rule-8"
   enabled         = true
  },
  "rule_2" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: ESXi Outbound Rule"
   enabled         = true
  },
  "rule_3" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-2, Lab1-Managed-Inbound-Rule-8"
   enabled         = true
  },
  "rule_4" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_200_0_0",
    "private_net_172_17_0_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-8"
   enabled         = true
  },
  "rule_5" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR-Outbound"
   enabled         = true
  },
  "rule_6" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_131",
    "private_net_10_7_9_132",
    "private_host_10_7_9_134",
   ]
   description     = "Generated using: Lab-AlphaNSXManager-Outbound"
   enabled         = true
  },
  "rule_7" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: vCenter Outbound Rule"
   enabled         = true
  },
  "rule_8" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_70_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab-NativeIntegrations-Internet-Access, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_9" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_104_0",
   ]
   description     = "Generated using: Lab-NativeIntegrations-Internet-Access"
   enabled         = true
  },
  "rule_10" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Outbound"
   enabled         = true
  },
  "rule_11" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_20_10_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-3"
   enabled         = true
  },
  "rule_12" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_0",
    "private_host_172_30_224_4",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_13" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_14" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-4, Lab1-Managed-Inbound-Rule-7"
   enabled         = true
  },
  "rule_15" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 80
   to_port         = 80
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_16" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_17" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 1500
   to_port         = 1500
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_18" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 3306
   to_port         = 3306
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_19" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_20" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
    "private_net_10_200_0_0",
    "private_net_172_17_0_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-7"
   enabled         = true
  },
  "rule_21" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR"
   enabled         = true
  },
  "rule_22" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_23" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 5432
   to_port         = 5432
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_24" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_25" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_26" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 9443
   to_port         = 9443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_27" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_28" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 80
   to_port         = 80
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_29" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_30" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 1500
   to_port         = 1500
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_31" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 3306
   to_port         = 3306
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_32" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "ingress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_33" = {
   security_groups = ["global_rules___all_traffic"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
 }
 
}

module "nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9binfratier1scgwsegments106012801731cd5984vpcf1cfc659"

 aws_region = "eu-west-1"
 # VPC Configuration
 vpc_cidr             = "10.60.128.0/17"
 vpc_name             = "/infra/tier-1s/cgw/segments-10.60.128.0/17"
 enable_dns_hostnames = true
 enable_dns_support   = true
 global_tags          = {
  "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
  "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
  "CreatedBy" = "AWSApplicationMigrationService",
 }
 
 # Subnet Configuration
 subnet_cidrs = [
  "10.60.209.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.209.0/24
  "10.60.192.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.192.0/24
  "10.60.195.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.195.0/24
  "10.60.194.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.194.0/24
  "10.60.208.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.208.0/24
  "10.60.144.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.144.0/24
  "10.60.200.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.60.200.0/24
 ]
 
 subnet_names = [
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.209.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.192.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.195.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.194.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.208.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.144.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.60.200.0/24",
 ]
 
 availability_zones = [
  "eu-west-1c",
  "eu-west-1c",
  "eu-west-1c",
  "eu-west-1c",
  "eu-west-1c",
  "eu-west-1c",
  "eu-west-1c",
 ]
 
 map_public_ip_on_launch = false
 
 vpc_tags = {
  Name = "/infra/tier-1s/cgw/segments-10.60.128.0/17"
 }
 
 # Security Configuration
 security_groups = {
  
 }
 
 network_definitions = {
  
 }
 
 rule_templates = {
  
 }
 
}

module "nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9binfratier1scgwsegments19216800177d8a0d74vpc4e3e5624"

 aws_region = "eu-west-1"
 # VPC Configuration
 vpc_cidr             = "192.168.0.0/17"
 vpc_name             = "/infra/tier-1s/cgw/segments-192.168.0.0/17"
 enable_dns_hostnames = true
 enable_dns_support   = true
 global_tags          = {
  "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
  "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
  "CreatedBy" = "AWSApplicationMigrationService",
 }
 
 # Subnet Configuration
 subnet_cidrs = [
  "192.168.85.0/24", # /infra/tier-1s/cgw/segments/Application_Network-192.168.85.0/24
  "192.168.102.0/24", # /infra/tier-1s/cgw/segments/LAB-SRM-DR-NET-192.168.102.0/24
  "192.168.103.0/24", # /infra/tier-1s/cgw/segments/Lab-Backup-Network-192.168.103.0/24
  "192.168.104.0/24", # /infra/tier-1s/cgw/segments/Lab-NativeIntegrations-net-192.168.104.0/24
  "192.168.80.0/24", # /infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-1-192.168.80.0/24
  "192.168.79.0/24", # /infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-4-192.168.79.0/24
  "192.168.81.0/24", # /infra/tier-1s/cgw/segments/Lab1-Disconnected-Network-192.168.81.0/24
  "192.168.101.0/24", # /infra/tier-1s/cgw/segments/Lab1-veeam-test-192.168.101.0/24
  "192.168.5.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-192.168.5.0/24
 ]
 
 subnet_names = [
  "/infra/tier-1s/cgw/segments/Application_Network-192.168.85.0/24",
  "/infra/tier-1s/cgw/segments/LAB-SRM-DR-NET-192.168.102.0/24",
  "/infra/tier-1s/cgw/segments/Lab-Backup-Network-192.168.103.0/24",
  "/infra/tier-1s/cgw/segments/Lab-NativeIntegrations-net-192.168.104.0/24",
  "/infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-1-192.168.80.0/24",
  "/infra/tier-1s/cgw/segments/Lab1-Alpha-Routed-Network-4-192.168.79.0/24",
  "/infra/tier-1s/cgw/segments/Lab1-Disconnected-Network-192.168.81.0/24",
  "/infra/tier-1s/cgw/segments/Lab1-veeam-test-192.168.101.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-192.168.5.0/24",
 ]
 
 availability_zones = [
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
 ]
 
 map_public_ip_on_launch = false
 
 vpc_tags = {
  Name = "/infra/tier-1s/cgw/segments-192.168.0.0/17"
 }
 
 # Security Configuration
 security_groups = {
  "grouped_lab_nativeintegrations_internet_accessegress___lab_nativeintegrations_vpcegress" = {
    name        = "Grouped Lab-NativeIntegrations-Internet-AccessEgress + Lab-NativeIntegrations-VPCEgress"
    description = "Generated using: Lab-NativeIntegrations-Internet-Access, Lab-NativeIntegrations-VPC"
    tags        = {}
  },
  "grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more" = {
    name        = "Grouped AlphaSDDC-Internet-Access-InboundIngress + AlphaSDDC-Internet-Access-OutboundEgress + Lab1-Managed-Inbound-Rule-1Ingress and 5 more"
    description = "Generated using: AlphaSDDC-Internet-Access-Inbound, AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-1, Lab1-Managed-Inbound-Rule-2, Lab1-Managed-Inbound-Rule-3, Lab1-Managed-Inbound-Rule-4, Lab1-Managed-Inbound-Rule-7, Lab1-Managed-Inbound-R"
    tags        = {}
  },
  "global_rules" = {
    name        = "Global Rules"
    description = "Generated using: AlphaSDDC-Internet-Access-Inbound, AlphaSDDC-Internet-Access-Outbound, ESXi Outbound Rule, Lab-Alpha-HCX-Inbound, Lab-Alpha-HCX-Outbound, Lab-AlphaNSXManager-Outbound, Lab-NativeIntegrations-Internet-Access, Lab1-Managed-Inbound-Rule-2, g"
    tags        = {}
  },
  "grouped_gv_awsdr_outboundegress___gv_awsdringress" = {
    name        = "Grouped gv-AWSDR-OutboundEgress + gv-AWSDRIngress"
    description = "Generated using: gv-AWSDR, gv-AWSDR-Outbound"
    tags        = {}
  },
  "grouped_dmztocgwingress___vrni_vcegress" = {
    name        = "Grouped DMZtoCGWIngress + vRNI-VCEgress"
    description = "Generated using: DMZtoCGW, vRNI-VC"
    tags        = {}
  },
  "grouped_clouddr_connectortoautosupportserveregress___clouddr_connectortobackupsiteegress___clouddr_connectortoorchestratoregress_and_2_more" = {
    name        = "Grouped CloudDR-ConnectorToAutoSupportServerEgress + CloudDR-ConnectorToBackupSiteEgress + CloudDR-ConnectorToOrchestratorEgress and 2 more"
    description = "Generated using: CloudDR-ConnectorToAutoSupportServer, CloudDR-ConnectorToBackupSite, CloudDR-ConnectorToOrchestrator, CloudDR-ConnectorToVCenter, CloudDR-VCenterInboundFromConnector"
    tags        = {}
  },
  "lab_alphavcenter_inbound_egress" = {
    name        = "Lab-AlphavCenter-Inbound-Egress"
    description = "Generated using: Lab-AlphavCenter-Inbound"
    tags        = {}
  },
  "grouped_lab_srm_demo_inboundingress___lab_srm_demo_outboundegress" = {
    name        = "Grouped lab-srm-demo-inboundIngress + lab-srm-demo-outboundEgress"
    description = "Generated using: lab-srm-demo-inbound, lab-srm-demo-outbound"
    tags        = {}
  },
  "gv_postgresql_ingress" = {
    name        = "gv-postgresql-Ingress"
    description = "Generated using: gv-postgresql"
    tags        = {}
  },
  "awsbackup_esxi_egress" = {
    name        = "AWSBackup_ESXi-Egress"
    description = "Generated using: AWSBackup_ESXi"
    tags        = {}
  },
  "lab_alphaesxi_inbound_egress" = {
    name        = "Lab-AlphaEsxi-Inbound-Egress"
    description = "Generated using: Lab-AlphaEsxi-Inbound"
    tags        = {}
  },
 }
 
 network_definitions = {
  "host_127_0_0_1" = "127.0.0.1/32",
  "host_18_116_122_214" = "18.116.122.214/32",
  "host_18_216_207_81" = "18.216.207.81/32",
  "host_64_13_152_86" = "64.13.152.86/32",
  "internet" = "0.0.0.0/0",
  "private_host_10_102_3_24" = "10.102.3.24/32",
  "private_host_10_7_9_131" = "10.7.9.131/32",
  "private_host_10_7_9_134" = "10.7.9.134/32",
  "private_host_10_7_9_196" = "10.7.9.196/32",
  "private_host_10_7_9_217" = "10.7.9.217/32",
  "private_host_172_30_224_4" = "172.30.224.4/32",
  "private_host_192_168_80_109" = "192.168.80.109/32",
  "private_host_192_168_80_131" = "192.168.80.131/32",
  "private_host_192_168_80_199" = "192.168.80.199/32",
  "private_host_192_168_80_50" = "192.168.80.50/32",
  "private_host_192_168_80_52" = "192.168.80.52/32",
  "private_host_192_168_80_97" = "192.168.80.97/32",
  "private_net_10_10_0_0" = "10.10.0.0/15",
  "private_net_10_1_10_0" = "10.1.10.0/24",
  "private_net_10_1_20_0" = "10.1.20.0/24",
  "private_net_10_1_30_0" = "10.1.30.0/24",
  "private_net_10_200_0_0" = "10.200.0.0/16",
  "private_net_10_3_0_2" = "10.3.0.2/31",
  "private_net_10_7_8_0" = "10.7.8.0/23",
  "private_net_10_7_8_32" = "10.7.8.32/27",
  "private_net_10_7_8_64" = "10.7.8.64/27",
  "private_net_10_7_9_132" = "10.7.9.132/31",
  "private_net_172_17_0_0" = "172.17.0.0/16",
  "private_net_172_200_100_0" = "172.200.100.0/23",
  "private_net_172_20_10_0" = "172.20.10.0/24",
  "private_net_192_168_101_0" = "192.168.101.0/24",
  "private_net_192_168_104_0" = "192.168.104.0/24",
  "private_net_192_168_105_0" = "192.168.105.0/24",
  "private_net_192_168_106_0" = "192.168.106.0/23",
  "private_net_192_168_251_0" = "192.168.251.0/24",
  "private_net_192_168_70_0" = "192.168.70.0/24",
  "private_net_192_168_79_0" = "192.168.79.0/24",
  "private_net_192_168_80_0" = "192.168.80.0/24",
 }
 
 rule_templates = {
  "rule_1" = {
   security_groups = ["grouped_lab_nativeintegrations_internet_accessegress___lab_nativeintegrations_vpcegress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
   ]
   description     = "Generated using: Lab-NativeIntegrations-VPC"
   enabled         = true
  },
  "rule_2" = {
   security_groups = ["grouped_lab_nativeintegrations_internet_accessegress___lab_nativeintegrations_vpcegress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: Lab-NativeIntegrations-Internet-Access"
   enabled         = true
  },
  "rule_3" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-1, Lab1-Managed-Inbound-Rule-8"
   enabled         = true
  },
  "rule_4" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
    "private_net_10_200_0_0",
    "private_net_172_17_0_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-8"
   enabled         = true
  },
  "rule_5" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 80
   to_port         = 80
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_6" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_7" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 1500
   to_port         = 1500
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_8" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 3306
   to_port         = 3306
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_9" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_10" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_20_10_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-3"
   enabled         = true
  },
  "rule_11" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-4, Lab1-Managed-Inbound-Rule-7"
   enabled         = true
  },
  "rule_12" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
    "private_net_10_200_0_0",
    "private_net_172_17_0_0",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-7"
   enabled         = true
  },
  "rule_13" = {
   security_groups = ["grouped_alphasddc_internet_access_inboundingress___alphasddc_internet_access_outboundegress___lab1_managed_inbound_rule_1ingress_and_5_more"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_14" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: ESXi Outbound Rule"
   enabled         = true
  },
  "rule_15" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR-Outbound"
   enabled         = true
  },
  "rule_16" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_131",
    "private_net_10_7_9_132",
    "private_host_10_7_9_134",
   ]
   description     = "Generated using: Lab-AlphaNSXManager-Outbound"
   enabled         = true
  },
  "rule_17" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: vCenter Outbound Rule"
   enabled         = true
  },
  "rule_18" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_70_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab-NativeIntegrations-Internet-Access, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_19" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_104_0",
   ]
   description     = "Generated using: Lab-NativeIntegrations-Internet-Access"
   enabled         = true
  },
  "rule_20" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Outbound"
   enabled         = true
  },
  "rule_21" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
    "private_net_10_7_8_0",
    "private_host_172_30_224_4",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_22" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_23" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 80
   to_port         = 80
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_24" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_25" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 1500
   to_port         = 1500
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_26" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 3306
   to_port         = 3306
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_27" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_28" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR"
   enabled         = true
  },
  "rule_29" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_30" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 5432
   to_port         = 5432
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_31" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_32" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_33" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 9443
   to_port         = 9443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_34" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_35" = {
   security_groups = ["grouped_gv_awsdr_outboundegress___gv_awsdringress"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: gv-AWSDR"
   enabled         = true
  },
  "rule_36" = {
   security_groups = ["grouped_gv_awsdr_outboundegress___gv_awsdringress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "internet",
   ]
   description     = "Generated using: gv-AWSDR-Outbound"
   enabled         = true
  },
  "rule_37" = {
   security_groups = ["grouped_dmztocgwingress___vrni_vcegress"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_3_0_2",
   ]
   description     = "Generated using: DMZtoCGW"
   enabled         = true
  },
  "rule_38" = {
   security_groups = ["grouped_dmztocgwingress___vrni_vcegress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_0",
   ]
   description     = "Generated using: vRNI-VC"
   enabled         = true
  },
  "rule_39" = {
   security_groups = ["grouped_clouddr_connectortoautosupportserveregress___clouddr_connectortobackupsiteegress___clouddr_connectortoorchestratoregress_and_2_more"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "host_18_116_122_214",
   ]
   description     = "Generated using: CloudDR-ConnectorToOrchestrator"
   enabled         = true
  },
  "rule_40" = {
   security_groups = ["grouped_clouddr_connectortoautosupportserveregress___clouddr_connectortobackupsiteegress___clouddr_connectortoorchestratoregress_and_2_more"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: CloudDR-ConnectorToVCenter, CloudDR-VCenterInboundFromConnector"
   enabled         = true
  },
  "rule_41" = {
   security_groups = ["grouped_clouddr_connectortoautosupportserveregress___clouddr_connectortobackupsiteegress___clouddr_connectortoorchestratoregress_and_2_more"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "host_64_13_152_86",
   ]
   description     = "Generated using: CloudDR-ConnectorToAutoSupportServer"
   enabled         = true
  },
  "rule_42" = {
   security_groups = ["grouped_clouddr_connectortoautosupportserveregress___clouddr_connectortobackupsiteegress___clouddr_connectortoorchestratoregress_and_2_more"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "host_18_216_207_81",
   ]
   description     = "Generated using: CloudDR-ConnectorToBackupSite"
   enabled         = true
  },
  "rule_43" = {
   security_groups = ["lab_alphavcenter_inbound_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: Lab-AlphavCenter-Inbound"
   enabled         = true
  },
  "rule_44" = {
   security_groups = ["lab_alphavcenter_inbound_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 7444
   to_port         = 7444
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: Lab-AlphavCenter-Inbound"
   enabled         = true
  },
  "rule_45" = {
   security_groups = ["lab_alphavcenter_inbound_egress"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: Lab-AlphavCenter-Inbound"
   enabled         = true
  },
  "rule_46" = {
   security_groups = ["grouped_lab_srm_demo_inboundingress___lab_srm_demo_outboundegress"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
   ]
   description     = "Generated using: lab-srm-demo-inbound"
   enabled         = true
  },
  "rule_47" = {
   security_groups = ["grouped_lab_srm_demo_inboundingress___lab_srm_demo_outboundegress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_10_0_0",
    "private_host_10_102_3_24",
   ]
   description     = "Generated using: lab-srm-demo-outbound"
   enabled         = true
  },
  "rule_48" = {
   security_groups = ["gv_postgresql_ingress"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "internet",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_49" = {
   security_groups = ["gv_postgresql_ingress"]
   direction       = "ingress"
   protocol        = "tcp"
   from_port       = 5432
   to_port         = 5432
   targets         = [
    "internet",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_50" = {
   security_groups = ["gv_postgresql_ingress"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "host_127_0_0_1",
   ]
   description     = "Rule for Security Group gv-postgresql-Ingress to disable default egress rule"
   enabled         = true
  },
  "rule_51" = {
   security_groups = ["awsbackup_esxi_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: AWSBackup_ESXi"
   enabled         = true
  },
  "rule_52" = {
   security_groups = ["awsbackup_esxi_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 902
   to_port         = 902
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: AWSBackup_ESXi"
   enabled         = true
  },
  "rule_53" = {
   security_groups = ["lab_alphaesxi_inbound_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: Lab-AlphaEsxi-Inbound"
   enabled         = true
  },
  "rule_54" = {
   security_groups = ["lab_alphaesxi_inbound_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 902
   to_port         = 902
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: Lab-AlphaEsxi-Inbound"
   enabled         = true
  },
  "rule_55" = {
   security_groups = ["lab_alphaesxi_inbound_egress"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 8000
   to_port         = 8000
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: Lab-AlphaEsxi-Inbound"
   enabled         = true
  },
  "rule_56" = {
   security_groups = ["lab_alphaesxi_inbound_egress"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: Lab-AlphaEsxi-Inbound"
   enabled         = true
  },
 }
 
}

module "nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9binfratier1scgwsegments10610018076449fbvpcfbafa236"

 aws_region = "eu-west-1"
 # VPC Configuration
 vpc_cidr             = "10.61.0.0/18"
 vpc_name             = "/infra/tier-1s/cgw/segments-10.61.0.0/18"
 enable_dns_hostnames = true
 enable_dns_support   = true
 global_tags          = {
  "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
  "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
  "CreatedBy" = "AWSApplicationMigrationService",
 }
 
 # Subnet Configuration
 subnet_cidrs = [
  "10.61.41.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.41.0/24
  "10.61.16.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.16.0/24
  "10.61.9.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.9.0/24
  "10.61.48.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.48.0/24
  "10.61.18.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.18.0/24
  "10.61.21.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.21.0/24
  "10.61.19.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.19.0/24
  "10.61.10.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.10.0/24
  "10.61.17.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.17.0/24
  "10.61.20.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.20.0/24
  "10.61.11.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.11.0/24
  "10.61.8.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.8.0/24
  "10.61.13.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.13.0/24
  "10.61.14.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.14.0/24
  "10.61.49.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.49.0/24
  "10.61.15.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.15.0/24
  "10.61.55.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.55.0/24
  "10.61.12.0/24", # /infra/tier-1s/cgw/segments/subnet-vifs-10.61.12.0/24
 ]
 
 subnet_names = [
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.41.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.16.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.9.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.48.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.18.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.21.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.19.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.10.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.17.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.20.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.11.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.8.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.13.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.14.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.49.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.15.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.55.0/24",
  "/infra/tier-1s/cgw/segments/subnet-vifs-10.61.12.0/24",
 ]
 
 availability_zones = [
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
  "eu-west-1b",
 ]
 
 map_public_ip_on_launch = false
 
 vpc_tags = {
  Name = "/infra/tier-1s/cgw/segments-10.61.0.0/18"
 }
 
 # Security Configuration
 security_groups = {
  
 }
 
 network_definitions = {
  
 }
 
 rule_templates = {
  
 }
 
}

module "nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74" {
 source = "./network-segments/nmd0c6c98c31bd3f1b9binfratier1scgwsegments106897026760b1bbevpc95807c74"

 aws_region = "eu-west-1"
 # VPC Configuration
 vpc_cidr             = "10.68.97.0/26"
 vpc_name             = "/infra/tier-1s/cgw/segments-10.68.97.0/26"
 enable_dns_hostnames = true
 enable_dns_support   = true
 global_tags          = {
  "AWSApplicationMigrationService:definition-id" = "nmd-0c6c98c31bd3f1b9b",
  "AWSApplicationMigrationService:execution-id" = "e06b00ac-2791-4776-9191-0e5615f87173",
  "CreatedBy" = "AWSApplicationMigrationService",
 }
 
 # Subnet Configuration
 subnet_cidrs = [
  "10.68.97.0/26", # /infra/tier-1s/cgw/segments/sddc-cloud-dr-proxy-network-10.68.97.0/26
 ]
 
 subnet_names = [
  "/infra/tier-1s/cgw/segments/sddc-cloud-dr-proxy-network-10.68.97.0/26",
 ]
 
 availability_zones = [
  "eu-west-1a",
 ]
 
 map_public_ip_on_launch = false
 
 vpc_tags = {
  Name = "/infra/tier-1s/cgw/segments-10.68.97.0/26"
 }
 
 # Security Configuration
 security_groups = {
  "global_rules" = {
    name        = "Global Rules"
    description = "Generated using: AlphaSDDC-Internet-Access-Inbound, AlphaSDDC-Internet-Access-Outbound, CloudDR-SystemRule-CloudDRToProxyVM, CloudDR-SystemRule-ProxyVMToCloudDR, CloudDR-SystemRule-ProxyVMTovCenter, CloudDR-SystemRule-vCenterHttpsInbound, ESXi Outbound Ru"
    tags        = {}
  },
 }
 
 network_definitions = {
  "private_host_10_7_8_253" = "10.7.8.253/32",
  "private_host_10_7_8_254" = "10.7.8.254/32",
  "private_host_10_7_9_131" = "10.7.9.131/32",
  "private_host_10_7_9_134" = "10.7.9.134/32",
  "private_host_10_7_9_196" = "10.7.9.196/32",
  "private_host_10_7_9_217" = "10.7.9.217/32",
  "private_host_172_30_224_4" = "172.30.224.4/32",
  "private_host_192_168_80_109" = "192.168.80.109/32",
  "private_host_192_168_80_131" = "192.168.80.131/32",
  "private_host_192_168_80_199" = "192.168.80.199/32",
  "private_host_192_168_80_50" = "192.168.80.50/32",
  "private_host_192_168_80_52" = "192.168.80.52/32",
  "private_host_192_168_80_97" = "192.168.80.97/32",
  "private_net_10_1_10_0" = "10.1.10.0/24",
  "private_net_10_1_20_0" = "10.1.20.0/24",
  "private_net_10_1_30_0" = "10.1.30.0/24",
  "private_net_10_7_192_0" = "10.7.192.0/18",
  "private_net_10_7_8_0" = "10.7.8.0/23",
  "private_net_10_7_8_32" = "10.7.8.32/27",
  "private_net_10_7_8_64" = "10.7.8.64/27",
  "private_net_10_7_9_132" = "10.7.9.132/31",
  "private_net_172_200_100_0" = "172.200.100.0/23",
  "private_net_192_168_101_0" = "192.168.101.0/24",
  "private_net_192_168_104_0" = "192.168.104.0/24",
  "private_net_192_168_105_0" = "192.168.105.0/24",
  "private_net_192_168_106_0" = "192.168.106.0/23",
  "private_net_192_168_251_0" = "192.168.251.0/24",
  "private_net_192_168_70_0" = "192.168.70.0/24",
  "private_net_192_168_79_0" = "192.168.79.0/24",
  "private_net_192_168_80_0" = "192.168.80.0/24",
 }
 
 rule_templates = {
  "rule_1" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_8_32",
    "private_net_10_7_8_64",
   ]
   description     = "Generated using: ESXi Outbound Rule"
   enabled         = true
  },
  "rule_2" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR-Outbound"
   enabled         = true
  },
  "rule_3" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_131",
    "private_net_10_7_9_132",
    "private_host_10_7_9_134",
   ]
   description     = "Generated using: Lab-AlphaNSXManager-Outbound"
   enabled         = true
  },
  "rule_4" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: vCenter Outbound Rule"
   enabled         = true
  },
  "rule_5" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_70_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab-NativeIntegrations-Internet-Access, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_6" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_192_168_104_0",
   ]
   description     = "Generated using: Lab-NativeIntegrations-Internet-Access"
   enabled         = true
  },
  "rule_7" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_8_253",
    "private_host_10_7_8_254",
   ]
   description     = "Generated using: CloudDR-SystemRule-CloudDRToProxyVM"
   enabled         = true
  },
  "rule_8" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Outbound"
   enabled         = true
  },
  "rule_9" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_1_10_0",
    "private_net_10_1_20_0",
    "private_net_10_1_30_0",
    "private_net_10_7_8_0",
    "private_host_172_30_224_4",
   ]
   description     = "Generated using: Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_10" = {
   security_groups = ["global_rules"]
   direction       = "ingress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Outbound, Lab1-Managed-Inbound-Rule-2"
   enabled         = true
  },
  "rule_11" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_10_7_192_0",
   ]
   description     = "Generated using: CloudDR-SystemRule-vCenterHttpsInbound"
   enabled         = true
  },
  "rule_12" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 80
   to_port         = 80
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_13" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_14" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 1500
   to_port         = 1500
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_15" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 3306
   to_port         = 3306
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_16" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_net_172_200_100_0",
    "private_net_192_168_70_0",
    "private_net_192_168_79_0",
    "private_net_192_168_80_0",
    "private_net_192_168_101_0",
    "private_net_192_168_105_0",
    "private_net_192_168_106_0",
    "private_net_192_168_251_0",
   ]
   description     = "Generated using: AlphaSDDC-Internet-Access-Inbound"
   enabled         = true
  },
  "rule_17" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_8_253",
    "private_host_10_7_8_254",
   ]
   description     = "Generated using: CloudDR-SystemRule-ProxyVMToCloudDR"
   enabled         = true
  },
  "rule_18" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "-1"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_192_168_80_50",
    "private_host_192_168_80_52",
    "private_host_192_168_80_97",
    "private_host_192_168_80_109",
    "private_host_192_168_80_199",
   ]
   description     = "Generated using: gv-AWSDR"
   enabled         = true
  },
  "rule_19" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_20" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 5432
   to_port         = 5432
   targets         = [
    "private_host_192_168_80_131",
   ]
   description     = "Generated using: gv-postgresql"
   enabled         = true
  },
  "rule_21" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: CloudDR-SystemRule-ProxyVMTovCenter"
   enabled         = true
  },
  "rule_22" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 7444
   to_port         = 7444
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: CloudDR-SystemRule-ProxyVMTovCenter"
   enabled         = true
  },
  "rule_23" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_196",
   ]
   description     = "Generated using: CloudDR-SystemRule-ProxyVMTovCenter"
   enabled         = true
  },
  "rule_24" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 22
   to_port         = 22
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_25" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 443
   to_port         = 443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_26" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "tcp"
   from_port       = 9443
   to_port         = 9443
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
  "rule_27" = {
   security_groups = ["global_rules"]
   direction       = "egress"
   protocol        = "icmp"
   from_port       = -1
   to_port         = -1
   targets         = [
    "private_host_10_7_9_217",
   ]
   description     = "Generated using: Lab-Alpha-HCX-Inbound"
   enabled         = true
  },
 }
 
}
