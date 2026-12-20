# Lab 01: S3 bucket, object and references

**Task:** create a versioned S3 bucket with a unique name and upload a file to it.

**Concepts**
- `random_id` to make the bucket name unique
- referencing one resource from another (`aws_s3_bucket.test_bucket.bucket`)
- `etag = filemd5(...)` so Terraform re-uploads the file when it changes
- `depends_on` so the object is uploaded only after versioning is on
- outputs