module "delivery_rules" {
  source = "../../delivery_rules"

  origin_server                           = var.origin_server
  cp_code_id                              = akamai_cp_code.delivery_cp_code.id
}
