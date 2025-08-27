module "workload-vpc" {
  source = "../../modules/workload-vpc"

  vpc_cidr             = var.vpc_cidr
  vpc_name             = var.vpc_name
  subnet_cidrs         = var.subnet_cidrs
  subnet_names         = var.subnet_names
  availability_zones   = var.availability_zones

  enable_dns_hostnames = var.enable_dns_hostnames
  enable_dns_support   = var.enable_dns_support
  map_public_ip_on_launch = var.map_public_ip_on_launch

  security_groups      = var.security_groups
  rule_templates       = var.rule_templates
  network_definitions  = var.network_definitions

  vpc_tags = var.vpc_tags
  security_tags = var.security_tags
}
