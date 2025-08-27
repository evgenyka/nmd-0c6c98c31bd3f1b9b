# Security Groups
resource "aws_security_group" "sg" {
  for_each = var.security_groups

  name        = each.value.name
  description = each.value.description
  vpc_id      = var.vpc_id

  tags = local.security_group_tags[each.key]

  lifecycle {
    create_before_destroy = true
  }
}

# Dynamic Ingress Rules
resource "aws_vpc_security_group_ingress_rule" "sg_ingress" {
  for_each = local.ingress_rules

  security_group_id = aws_security_group.sg[each.value.sg_key].id
  cidr_ipv4         = each.value.cidr_block
  description       = each.value.description
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = each.value.protocol

  tags = {
    Name        = each.key
    Direction   = "ingress"
  }
}

# Dynamic Egress Rules
resource "aws_vpc_security_group_egress_rule" "sg_egress" {
  for_each = local.egress_rules

  security_group_id = aws_security_group.sg[each.value.sg_key].id
  cidr_ipv4         = each.value.cidr_block
  description       = each.value.description
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  ip_protocol       = each.value.protocol

  tags = {
    Name        = each.key
    Direction   = "egress"
  }
}
