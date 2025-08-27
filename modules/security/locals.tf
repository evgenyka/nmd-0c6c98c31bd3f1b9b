locals {
  all_networks = merge(
    var.network_definitions,
    {
      "internet" = "0.0.0.0/0"  # Internet access
      "0.0.0.0/0" = "0.0.0.0/0"  # Internet access
    }
  )

  # Filter enabled rule templates
  enabled_rule_templates = {
    for rule_key, rule_config in var.rule_templates :
    rule_key => rule_config
    if rule_config.enabled
  }

  # Expand rule templates into individual rules
  expanded_rules = flatten([
    for rule_key, rule_config in local.enabled_rule_templates : [
      for sg_key in rule_config.security_groups : [
        for target in rule_config.targets : {
          rule_id         = "${sg_key}-${rule_key}-${target}"
          sg_key          = sg_key
          rule_key        = rule_key
          direction       = rule_config.direction
          protocol        = rule_config.protocol
          from_port       = rule_config.from_port
          to_port         = rule_config.to_port
          cidr_block      = lookup(local.all_networks, target, target)
          description     = "${rule_config.description} - ${target}"
        }
      ]
    ]
  ])

  # Create maps for ingress and egress rules
  ingress_rules = {
    for rule in local.expanded_rules :
    rule.rule_id => rule
    if contains(["ingress", "both"], rule.direction)
  }

  egress_rules = {
    for rule in local.expanded_rules :
    rule.rule_id => rule
    if contains(["egress", "both"], rule.direction)
  }

  # Generate security group tags
  security_group_tags = {
    for sg_key, sg_config in var.security_groups :
    sg_key => merge(
      var.tags,
      sg_config.tags,
      {
        Name           = sg_key
        AssociatedWith = var.vpc_cidr
        RuleCount      = length([for rule in local.expanded_rules : rule if rule.sg_key == sg_key])
      }
    )
  }
}
