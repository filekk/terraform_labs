provider "aws" {
    region = "eu-central-1"
}

resource "random_id" "random_generator" {
  byte_length = 4
}

resource "aws_s3_bucket" "test_bucket"{
    bucket = "czepiel-lab1-${random_id.random_generator.hex}"
    force_destroy = true
}

resource "aws_s3_bucket_versioning" "test_versioning" {
  bucket = aws_s3_bucket.test_bucket.bucket

  versioning_configuration {
  status = "Enabled"
  }
}

resource "aws_s3_object" "test_object" {
  bucket = aws_s3_bucket.test_bucket.bucket
  key = "test_object_key"
  source = "${path.module}/hello.txt"
  etag = filemd5("${path.module}/hello.txt")

  depends_on = [ aws_s3_bucket_versioning.test_versioning ]
}