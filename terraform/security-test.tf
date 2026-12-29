resource "aws_s3_bucket" "security_test" {
  bucket = "devsecops-security-training-example"
}

resource "aws_s3_bucket_public_access_block" "security_test" {
  bucket = aws_s3_bucket.security_test.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}
resource "aws_kms_key" "security_test" {
  description         = "KMS key for DevSecOps training"
  enable_key_rotation = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "security_test" {
  bucket = aws_s3_bucket.security_test.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.security_test.arn
      sse_algorithm     = "aws:kms"
    }
  }
}
