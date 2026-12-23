resource "aws_ssm_parameter" "this" {
  for_each = nonsensitive(toset(keys(var.parameters)))

  # TODO: Create SSM parameter (name = "/${var.prefix}/${each.key}", type, value from var.parameters) (see Section 4.9)

  tags = { Name = "/${var.prefix}/${each.key}" }
}
