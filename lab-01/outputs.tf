output "s3_name" {
  value = aws_s3_bucket.test_bucket.bucket
}

output "object_name" {
  value = aws_s3_object.test_object.version_id
}