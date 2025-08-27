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
