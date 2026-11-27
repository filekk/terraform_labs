provider "aws" {
    region = "eu-central-1"
}

resource "random_id" "random_generator" {
  byte_length = 4

  keepers = {
    id = value
  }
}

resource "aws_s3_bucket" "test_bucket"{
    bucket = "czepiel-lab1-${random_id.server.keepers.id}"
    bucket_namespace = "account-regional"
}

resource "aws_s3_bucket_versioning"