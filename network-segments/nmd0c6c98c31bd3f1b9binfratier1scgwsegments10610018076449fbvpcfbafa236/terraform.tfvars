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
