terraform {
  required_providers {
    akamai = {
      source  = "akamai/akamai"
      version = ">= 10.1.0"
    }
  }
  required_version = ">= 1.0"
}

data "akamai_property_rules_template" "my_rules" {
  template_file = abspath("${path.module}/json/main.json")
  variables {
    name  = "origin_server"
    value = var.origin_server
    type  = "string"
  }
  variables {
    name  = "cp_code_id"
    value = var.cp_code_id
    type  = "number"
  }
}

output "rules" {
  value = data.akamai_property_rules_template.my_rules.json
}

output "rule_format" {
  #value = data.akamai_property_rules_template.rule_default.rule_format
  value = "latest"
}
