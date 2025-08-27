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
