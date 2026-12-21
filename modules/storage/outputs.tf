output "assets_bucket_name" {
  value      = data.aws_s3_bucket.assets.bucket
  depends_on = [aws_s3_bucket_policy.alb_logs]
}
