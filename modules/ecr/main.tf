resource "aws_ecr_repository" "this" {
  for_each             = toset(var.repositories)
  name                 = "${var.prefix}-${each.key}"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = false # TODO: check the module specification (Section 4.10)
  }

  tags = { Name = "${var.prefix}-${each.key}" }
}

# TODO: Add aws_ecr_lifecycle_policy for every repository that keeps only the last 10 images (Section 4.10)
