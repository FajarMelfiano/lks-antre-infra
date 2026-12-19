resource "aws_ecr_repository" "this" {
  for_each             = toset(var.repositories)
  name                 = "${var.prefix}-${each.key}"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = false # TODO: check the module specification
  }

  tags = { Name = "${var.prefix}-${each.key}" }
}

# TODO: Add a lifecycle policy to every repository that keeps only the last 10 images
