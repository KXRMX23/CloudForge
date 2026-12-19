resource "aws_s3_bucket" "cloudforge_artifacts" {
  bucket = "cloudforge-terraform-artifacts"

  tags = {
    Project     = "CloudForge"
    Environment = "LocalStack"
    ManagedBy   = "Terraform"
    Day         = "10"
  }
}

resource "aws_s3_bucket_public_access_block" "cloudforge_artifacts" {
  bucket = aws_s3_bucket.cloudforge_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "cloudforge_artifacts" {
  bucket = aws_s3_bucket.cloudforge_artifacts.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "cloudforge_artifacts" {
  bucket = aws_s3_bucket.cloudforge_artifacts.id

  rule {
    id     = "artifact-retention"
    status = "Enabled"

    filter {}

    expiration {
      days = 90
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  depends_on = [
    aws_s3_bucket_versioning.cloudforge_artifacts
  ]
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudforge_artifacts" {
  bucket = aws_s3_bucket.cloudforge_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }

    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket" "cloudforge_access_logs" {
  bucket = "cloudforge-access-logs"

  tags = {
    Project     = "CloudForge"
    Environment = "LocalStack"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_public_access_block" "cloudforge_access_logs" {
  bucket = aws_s3_bucket.cloudforge_access_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "cloudforge_access_logs" {
  bucket = aws_s3_bucket.cloudforge_access_logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "cloudforge_access_logs" {
  bucket = aws_s3_bucket.cloudforge_access_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }

    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "cloudforge_access_logs" {
  bucket = aws_s3_bucket.cloudforge_access_logs.id

  rule {
    id     = "access-log-retention"
    status = "Enabled"

    filter {}

    expiration {
      days = 90
    }

    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  depends_on = [
    aws_s3_bucket_versioning.cloudforge_access_logs
  ]
}

resource "aws_s3_bucket_logging" "cloudforge_artifacts" {
  bucket = aws_s3_bucket.cloudforge_artifacts.id

  target_bucket = aws_s3_bucket.cloudforge_access_logs.id
  target_prefix = "s3-access-logs/"
}