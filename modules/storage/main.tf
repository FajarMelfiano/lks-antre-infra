data "aws_elb_service_account" "main" {}

locals {
  bucket_name = "${var.prefix}-assets-${var.participant_name}"
}

# AWS Academy Learner Lab SCP explicitly denies s3:GetBucketObjectLockConfiguration,
# which the native aws_s3_bucket resource calls during Read. Provision the bucket
# shell via CloudFormation and configure all settings with aws_s3_bucket_* resources
# referencing data.aws_s3_bucket.assets.id below.
resource "aws_cloudformation_stack" "assets_bucket" {
  name = "${var.prefix}-assets-bucket"
  template_body = jsonencode({
    AWSTemplateFormatVersion = "2010-09-09"
    Resources = {
      AssetsBucket = {
        Type = "AWS::S3::Bucket"
        Properties = {
          BucketName = local.bucket_name
          Tags = [
            { Key = "Name", Value = local.bucket_name }
          ]
        }
      }
    }
    Outputs = {
      BucketName = { Value = { Ref = "AssetsBucket" } }
    }
  })
  tags = { Name = local.bucket_name }
}

data "aws_s3_bucket" "assets" {
  bucket     = aws_cloudformation_stack.assets_bucket.outputs["BucketName"]
  depends_on = [aws_cloudformation_stack.assets_bucket]
}

resource "aws_s3_bucket_versioning" "assets" {
  bucket = data.aws_s3_bucket.assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

# TODO: Enable default server-side encryption (SSE-S3 / AES256) for the assets bucket
#       (use bucket = data.aws_s3_bucket.assets.id)

resource "aws_s3_bucket_public_access_block" "assets" {
  bucket                  = data.aws_s3_bucket.assets.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# TODO: Add the lifecycle configuration described in Section 4.8 (bucket = data.aws_s3_bucket.assets.id):
#   rule 1 "alb-logs-tiering"  : prefix alb-logs/ -> STANDARD_IA after 30 days, expire after 90 days
#   rule 2 "noncurrent-cleanup": whole bucket -> delete noncurrent versions after 60 days

# Allow the regional Elastic Load Balancing account to write access logs
resource "aws_s3_bucket_policy" "alb_logs" {
  bucket = data.aws_s3_bucket.assets.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "AllowALBAccessLogs"
      Effect    = "Allow"
      Principal = { AWS = data.aws_elb_service_account.main.arn }
      Action    = "s3:PutObject"
      Resource  = "${data.aws_s3_bucket.assets.arn}/alb-logs/*"
    }]
  })
  depends_on = [aws_s3_bucket_public_access_block.assets]
}
