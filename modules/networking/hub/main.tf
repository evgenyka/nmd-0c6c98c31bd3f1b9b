# Hub module - creates the central transit gateway and associated VPCs

resource "aws_vpc" "inspection_vpc" {
  cidr_block           = var.inspection_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = merge(
    {
      Name = "Inspection VPC"
    },
    var.tags
  )
}

resource "aws_vpc" "outbound_vpc" {
  cidr_block           = var.outbound_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = merge(
    {
      Name = "Outbound VPC"
    },
    var.tags
  )
}

resource "aws_vpc" "inbound_vpc" {
  cidr_block           = var.inbound_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  instance_tenancy     = "default"
  tags = merge(
    {
      Name = "Inbound VPC"
    },
    var.tags
  )
}

# Create Internet Gateways
resource "aws_internet_gateway" "outbound_igw" {
  tags = merge(
    {
      Name = "Outbound Internet Gateway"
    },
    var.tags
  )
}

resource "aws_internet_gateway" "inbound_igw" {
  tags = merge(
    {
      Name = "Inbound Internet Gateway"
    },
    var.tags
  )
}

# Attach Internet Gateways to VPCs
resource "aws_internet_gateway_attachment" "outbound_igw_attachment" {
  internet_gateway_id = aws_internet_gateway.outbound_igw.id
  vpc_id              = aws_vpc.outbound_vpc.id
}

resource "aws_internet_gateway_attachment" "inbound_igw_attachment" {
  internet_gateway_id = aws_internet_gateway.inbound_igw.id
  vpc_id              = aws_vpc.inbound_vpc.id
}

# Create EIPs for NAT Gateways
resource "aws_eip" "outbound_nat_eip_0" {
  domain = "vpc"
  tags = merge(
    {
      Name = "Outbound NAT Gateway EIP for subnet ${aws_subnet.outbound_private_subnet_0.tags.Name}"
    },
    var.tags
  )
}

resource "aws_eip" "outbound_nat_eip_1" {
  domain = "vpc"
  tags = merge(
    {
      Name = "Outbound NAT Gateway EIP for subnet ${aws_subnet.outbound_private_subnet_1.tags.Name}"
    },
    var.tags
  )
}

resource "aws_eip" "outbound_nat_eip_2" {
  domain = "vpc"
  tags = merge(
    {
      Name = "Outbound NAT Gateway EIP for subnet ${aws_subnet.outbound_private_subnet_2.tags.Name}"
    },
    var.tags
  )
}

# Create Transit Gateway
resource "aws_ec2_transit_gateway" "tgw" {
  default_route_table_association = var.default_route_table_association
  default_route_table_propagation = var.default_route_table_propagation
  auto_accept_shared_attachments = var.auto_accept_shared_attachments
  tags = merge(
    {
      Name = var.transit_gateway_name
    },
    var.tags
  )
}

# Create Transit Gateway Route Tables
resource "aws_ec2_transit_gateway_route_table" "inspected_rt" {
  tags = merge(
    {
      Name = "Inspected"
    },
    var.tags
  )
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
}

resource "aws_ec2_transit_gateway_route_table" "uninspected_rt" {
  tags = merge(
    {
      Name = "Uninspected"
    },
    var.tags
  )
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
}

# Create Inspection VPC Subnets
resource "aws_subnet" "inspection_subnet_0" {
  availability_zone       = "${var.aws_region}a"
  cidr_block              = cidrsubnet(var.inspection_vpc_cidr, 2, 0)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Inspection Subnet for availability zone ${var.aws_region}a"
    },
    var.tags
  )
  vpc_id = aws_vpc.inspection_vpc.id
}

resource "aws_subnet" "inspection_subnet_1" {
  availability_zone       = "${var.aws_region}b"
  cidr_block              = cidrsubnet(var.inspection_vpc_cidr, 2, 1)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Inspection Subnet for availability zone ${var.aws_region}b"
    },
    var.tags
  )
  vpc_id = aws_vpc.inspection_vpc.id
}

resource "aws_subnet" "inspection_subnet_2" {
  availability_zone       = "${var.aws_region}c"
  cidr_block              = cidrsubnet(var.inspection_vpc_cidr, 2, 2)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Inspection Subnet for availability zone ${var.aws_region}c"
    },
    var.tags
  )
  vpc_id = aws_vpc.inspection_vpc.id
}

# Create Inspection Route Table
resource "aws_route_table" "inspection_rt" {
  tags = merge(
    {
      Name = "Route table for Inspection"
    },
    var.tags
  )
  vpc_id = aws_vpc.inspection_vpc.id
}

# Create Outbound VPC Subnets
resource "aws_subnet" "outbound_private_subnet_0" {
  availability_zone       = "${var.aws_region}a"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 0)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Outbound Private Subnet for availability zone ${var.aws_region}a"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_subnet" "outbound_private_subnet_1" {
  availability_zone       = "${var.aws_region}b"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 1)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Outbound Private Subnet for availability zone ${var.aws_region}b"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_subnet" "outbound_private_subnet_2" {
  availability_zone       = "${var.aws_region}c"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 2)
  map_public_ip_on_launch = false
  tags = merge(
    {
      Name = "Outbound Private Subnet for availability zone ${var.aws_region}c"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_subnet" "outbound_public_subnet_0" {
  availability_zone       = "${var.aws_region}a"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 3)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Outbound Public Subnet for availability zone ${var.aws_region}a"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_subnet" "outbound_public_subnet_1" {
  availability_zone       = "${var.aws_region}b"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 4)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Outbound Public Subnet for availability zone ${var.aws_region}b"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_subnet" "outbound_public_subnet_2" {
  availability_zone       = "${var.aws_region}c"
  cidr_block              = cidrsubnet(var.outbound_vpc_cidr, 3, 5)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Outbound Public Subnet for availability zone ${var.aws_region}c"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

# Create Outbound Route Tables
resource "aws_route_table" "outbound_private_rt_0" {
  tags = merge(
    {
      Name = "Route table for subnet ${aws_subnet.outbound_private_subnet_0.tags.Name}"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_route_table" "outbound_private_rt_1" {
  tags = merge(
    {
      Name = "Route table for subnet ${aws_subnet.outbound_private_subnet_1.tags.Name}"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_route_table" "outbound_private_rt_2" {
  tags = merge(
    {
      Name = "Route table for subnet ${aws_subnet.outbound_private_subnet_2.tags.Name}"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

resource "aws_route_table" "outbound_public_rt" {
  tags = merge(
    {
      Name = "RouteTable Outbound Public"
    },
    var.tags
  )
  vpc_id = aws_vpc.outbound_vpc.id
}

# Create Inbound VPC Subnets
resource "aws_subnet" "inbound_subnet_0" {
  availability_zone       = "${var.aws_region}a"
  cidr_block              = cidrsubnet(var.inbound_vpc_cidr, 2, 0)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Inbound Subnet for availability zone ${var.aws_region}a"
    },
    var.tags
  )
  vpc_id = aws_vpc.inbound_vpc.id
}

resource "aws_subnet" "inbound_subnet_1" {
  availability_zone       = "${var.aws_region}b"
  cidr_block              = cidrsubnet(var.inbound_vpc_cidr, 2, 1)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Inbound Subnet for availability zone ${var.aws_region}b"
    },
    var.tags
  )
  vpc_id = aws_vpc.inbound_vpc.id
}

resource "aws_subnet" "inbound_subnet_2" {
  availability_zone       = "${var.aws_region}c"
  cidr_block              = cidrsubnet(var.inbound_vpc_cidr, 2, 2)
  map_public_ip_on_launch = true
  tags = merge(
    {
      Name = "Inbound Subnet for availability zone ${var.aws_region}c"
    },
    var.tags
  )
  vpc_id = aws_vpc.inbound_vpc.id
}

# Create Inbound Route Table
resource "aws_route_table" "inbound_public_rt" {
  tags = merge(
    {
      Name = "RouteTable Inbound Public"
    },
    var.tags
  )
  vpc_id = aws_vpc.inbound_vpc.id
}

# Create NAT Gateways
resource "aws_nat_gateway" "outbound_nat_0" {
  allocation_id = aws_eip.outbound_nat_eip_0.id
  subnet_id     = aws_subnet.outbound_private_subnet_0.id
  tags = merge(
    {
      Name = "Outbound NAT Gateway for subnet ${aws_subnet.outbound_private_subnet_0.tags.Name}"
    },
    var.tags
  )
}

resource "aws_nat_gateway" "outbound_nat_1" {
  allocation_id = aws_eip.outbound_nat_eip_1.id
  subnet_id     = aws_subnet.outbound_private_subnet_1.id
  tags = merge(
    {
      Name = "Outbound NAT Gateway for subnet ${aws_subnet.outbound_private_subnet_1.tags.Name}"
    },
    var.tags
  )
}

resource "aws_nat_gateway" "outbound_nat_2" {
  allocation_id = aws_eip.outbound_nat_eip_2.id
  subnet_id     = aws_subnet.outbound_private_subnet_2.id
  tags = merge(
    {
      Name = "Outbound NAT Gateway for subnet ${aws_subnet.outbound_private_subnet_2.tags.Name}"
    },
    var.tags
  )
}

# Create Transit Gateway VPC Attachments
resource "aws_ec2_transit_gateway_vpc_attachment" "inspection_attachment" {
  appliance_mode_support = "enable"
  subnet_ids = [
    aws_subnet.inspection_subnet_0.id,
    aws_subnet.inspection_subnet_1.id,
    aws_subnet.inspection_subnet_2.id
  ]
  tags = merge(
    {
      Name = "TGW Inspection VPC attachment"
    },
    var.tags
  )
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.inspection_vpc.id
}

resource "aws_ec2_transit_gateway_vpc_attachment" "outbound_attachment" {
  appliance_mode_support = "disable"
  subnet_ids = [
    aws_subnet.outbound_private_subnet_0.id,
    aws_subnet.outbound_private_subnet_1.id,
    aws_subnet.outbound_private_subnet_2.id
  ]
  tags = merge(
    {
      Name = "TGW Outbound VPC attachment"
    },
    var.tags
  )
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.outbound_vpc.id
}

resource "aws_ec2_transit_gateway_vpc_attachment" "inbound_attachment" {
  appliance_mode_support = "disable"
  subnet_ids = [
    aws_subnet.inbound_subnet_0.id,
    aws_subnet.inbound_subnet_1.id,
    aws_subnet.inbound_subnet_2.id
  ]
  tags = merge(
    {
      Name = "TGW Inbound VPC attachment"
    },
    var.tags
  )
  transit_gateway_id = aws_ec2_transit_gateway.tgw.id
  vpc_id             = aws_vpc.inbound_vpc.id
}

# Associate Transit Gateway Route Tables
resource "aws_ec2_transit_gateway_route_table_association" "inspection_rt_association" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.inspection_attachment.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.inspected_rt.id
}

resource "aws_ec2_transit_gateway_route_table_association" "outbound_rt_association" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.outbound_attachment.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.uninspected_rt.id
}

resource "aws_ec2_transit_gateway_route_table_association" "inbound_rt_association" {
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.inbound_attachment.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.uninspected_rt.id
}

# Create Transit Gateway Routes
resource "aws_ec2_transit_gateway_route" "default_to_inspection" {
  destination_cidr_block         = "0.0.0.0/0"
  transit_gateway_attachment_id  = aws_ec2_transit_gateway_vpc_attachment.inspection_attachment.id
  transit_gateway_route_table_id = aws_ec2_transit_gateway_route_table.uninspected_rt.id
}

# Create Route Table Associations
resource "aws_route_table_association" "inspection_rt_association_0" {
  route_table_id = aws_route_table.inspection_rt.id
  subnet_id      = aws_subnet.inspection_subnet_0.id
}

resource "aws_route_table_association" "inspection_rt_association_1" {
  route_table_id = aws_route_table.inspection_rt.id
  subnet_id      = aws_subnet.inspection_subnet_1.id
}

resource "aws_route_table_association" "inspection_rt_association_2" {
  route_table_id = aws_route_table.inspection_rt.id
  subnet_id      = aws_subnet.inspection_subnet_2.id
}

resource "aws_route_table_association" "outbound_private_rt_association_0" {
  route_table_id = aws_route_table.outbound_private_rt_0.id
  subnet_id      = aws_subnet.outbound_private_subnet_0.id
}

resource "aws_route_table_association" "outbound_private_rt_association_1" {
  route_table_id = aws_route_table.outbound_private_rt_1.id
  subnet_id      = aws_subnet.outbound_private_subnet_1.id
}

resource "aws_route_table_association" "outbound_private_rt_association_2" {
  route_table_id = aws_route_table.outbound_private_rt_2.id
  subnet_id      = aws_subnet.outbound_private_subnet_2.id
}

resource "aws_route_table_association" "outbound_public_rt_association_0" {
  route_table_id = aws_route_table.outbound_public_rt.id
  subnet_id      = aws_subnet.outbound_public_subnet_0.id
}

resource "aws_route_table_association" "outbound_public_rt_association_1" {
  route_table_id = aws_route_table.outbound_public_rt.id
  subnet_id      = aws_subnet.outbound_public_subnet_1.id
}

resource "aws_route_table_association" "outbound_public_rt_association_2" {
  route_table_id = aws_route_table.outbound_public_rt.id
  subnet_id      = aws_subnet.outbound_public_subnet_2.id
}

resource "aws_route_table_association" "inbound_rt_association_0" {
  route_table_id = aws_route_table.inbound_public_rt.id
  subnet_id      = aws_subnet.inbound_subnet_0.id
}

resource "aws_route_table_association" "inbound_rt_association_1" {
  route_table_id = aws_route_table.inbound_public_rt.id
  subnet_id      = aws_subnet.inbound_subnet_1.id
}

resource "aws_route_table_association" "inbound_rt_association_2" {
  route_table_id = aws_route_table.inbound_public_rt.id
  subnet_id      = aws_subnet.inbound_subnet_2.id
}

# Create Routes
resource "aws_route" "inspection_to_tgw" {
  destination_cidr_block = "0.0.0.0/0"
  route_table_id         = aws_route_table.inspection_rt.id
  transit_gateway_id     = aws_ec2_transit_gateway.tgw.id
}

resource "aws_route" "outbound_private_to_nat_0" {
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.outbound_nat_0.id
  route_table_id         = aws_route_table.outbound_private_rt_0.id
}

resource "aws_route" "outbound_private_to_nat_1" {
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.outbound_nat_1.id
  route_table_id         = aws_route_table.outbound_private_rt_1.id
}

resource "aws_route" "outbound_private_to_nat_2" {
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.outbound_nat_2.id
  route_table_id         = aws_route_table.outbound_private_rt_2.id
}
