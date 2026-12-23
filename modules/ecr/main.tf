resource "aws_ecr_repository" "this" {
  for_each = toset(var.repositories)

  # TODO: Configure ECR repository "${var.prefix}-${each.key}", image_tag_mutability,
  #       force_delete, image_scanning_configuration (scan_on_push), and tags (see Section 4.10)
}

resource "aws_ecr_lifecycle_policy" "this" {
  for_each = aws_ecr_repository.this

  # TODO: Add a lifecycle policy to every repository that keeps only the last 10 images (see Section 4.10)
}
