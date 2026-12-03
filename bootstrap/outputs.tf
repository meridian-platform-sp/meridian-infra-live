output "state_bucket_name" {
  description = "S3 bucket that stores Terraform state for all Meridian stacks"
  value       = aws_s3_bucket.tfstate.id
}

output "state_bucket_arn" {
  description = "ARN of the state bucket (used later in CI IAM policies)"
  value       = aws_s3_bucket.tfstate.arn
}
