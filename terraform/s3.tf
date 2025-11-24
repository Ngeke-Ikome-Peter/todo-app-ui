resource "aws_s3_bucket" "terraform_state" {
  bucket = "${var.project_name}-tf-state-${var.account_id}"

  tags = {
    Name = "${var.project_name}-tf-state-${var.account_id}"
  }
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.terraform_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "sse" {
  bucket = aws_s3_bucket.terraform_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

