data "aws_elb_service_account" "main" {}

locals {
  bucket_name = "${var.prefix}-assets-${var.participant_name}"
}

# AWS Academy Learner Lab SCP explicitly denies s3:GetBucketObjectLockConfiguration,
# which the native aws_s3_bucket resource calls during Read. Provision the bucket
# shell via CloudFormation and configure all settings with aws_s3_bucket_* resources
# referencing data.aws_s3_bucket.assets.id below.
resource "aws_cloudformation_stack" "assets_bucket" {
  # TODO: Provision AWS::S3::Bucket (local.bucket_name) via CloudFormation stack
  #       and export BucketName output (see Section 4.8)

  tags = { Name = local.bucket_name }
}

data "aws_s3_bucket" "assets" {
  # TODO: Reference aws_cloudformation_stack.assets_bucket.outputs["BucketName"] (see Section 4.8)
}

resource "aws_s3_bucket_versioning" "assets" {
  # TODO: Enable bucket versioning on data.aws_s3_bucket.assets.id (see Section 4.8)
}

resource "aws_s3_bucket_server_side_encryption_configuration" "assets" {
  # TODO: Enable default server-side encryption (SSE-S3 / AES256) for data.aws_s3_bucket.assets.id (see Section 4.8)
}

resource "aws_s3_bucket_public_access_block" "assets" {
  # TODO: Block all public ACLs and public bucket policies on data.aws_s3_bucket.assets.id (see Section 4.8)
}

resource "aws_s3_bucket_lifecycle_configuration" "assets" {
  # TODO: Add lifecycle configuration for data.aws_s3_bucket.assets.id (see Section 4.8):
  #   rule 1 "alb-logs-tiering"  : prefix alb-logs/ -> STANDARD_IA after 30 days, expire after 90 days
  #   rule 2 "noncurrent-cleanup": whole bucket -> delete noncurrent versions after 60 days
}

resource "aws_s3_bucket_policy" "alb_logs" {
  # TODO: Allow data.aws_elb_service_account.main.arn to s3:PutObject into
  #       "${data.aws_s3_bucket.assets.arn}/alb-logs/*" (see Section 4.8)
}
