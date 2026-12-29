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
resource "aws_s3_bucket_public_access_block" "security_test" {
  bucket = aws_s3_bucket.security_test.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
