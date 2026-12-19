data "aws_elb_service_account" "main" {}

resource "aws_s3_bucket" "assets" {
  bucket        = "${var.prefix}-assets-${var.participant_name}"
  force_destroy = true
  tags          = { Name = "${var.prefix}-assets-${var.participant_name}" }
}

resource "aws_s3_bucket_versioning" "assets" {
  bucket = aws_s3_bucket.assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

# TODO: Enable default server-side encryption (SSE-S3 / AES256) for the assets bucket

resource "aws_s3_bucket_public_access_block" "assets" {
  bucket                  = aws_s3_bucket.assets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# TODO: Add the lifecycle configuration described in the module:
#   rule 1 "alb-logs-tiering"  : prefix alb-logs/ -> STANDARD_IA after 30 days, expire after 90 days
#   rule 2 "noncurrent-cleanup": whole bucket -> delete noncurrent versions after 60 days

# Allow the regional Elastic Load Balancing account to write access logs
resource "aws_s3_bucket_policy" "alb_logs" {
  bucket = aws_s3_bucket.assets.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowALBAccessLogs"
      Effect    = "Allow"
      Principal = { AWS = data.aws_elb_service_account.main.arn }
      Action    = "s3:PutObject"
      Resource  = "${aws_s3_bucket.assets.arn}/alb-logs/*"
    }]
  })
  depends_on = [aws_s3_bucket_public_access_block.assets]
}
