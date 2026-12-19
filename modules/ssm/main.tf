resource "aws_ssm_parameter" "this" {
  for_each = nonsensitive(toset(keys(var.parameters)))
  name     = "/${var.prefix}/${each.key}"
  type     = var.parameters[each.key].type
  value    = var.parameters[each.key].value
  tags     = { Name = "/${var.prefix}/${each.key}" }
}
