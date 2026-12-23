resource "aws_ssm_parameter" "this" {
  for_each = nonsensitive(toset(keys(var.parameters)))

  # TODO: Create SSM parameters "/${var.prefix}/${each.key}" with type and value from var.parameters (see Section 4.9)
}
