resource "aws_ecr_repository" "this" {
  for_each = toset(var.repositories)

  # TODO: Configure ECR repository (name, image_tag_mutability, force_delete,
  #       image_scanning_configuration with scan_on_push) (see Section 4.10)

  tags = { Name = "${var.prefix}-${each.key}" }
}

resource "aws_ecr_lifecycle_policy" "this" {
  for_each = aws_ecr_repository.this

  # TODO: Add lifecycle policy keeping only the last 10 images per repository (see Section 4.10)
}
