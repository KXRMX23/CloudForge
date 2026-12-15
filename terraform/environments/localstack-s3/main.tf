resource "aws_s3_bucket" "cloudforge_artifacts" {
  bucket = "cloudforge-terraform-artifacts"

  tags = {
    Project     = "CloudForge"
    Environment = "LocalStack"
    ManagedBy   = "Terraform"
    Day         = "10"
  }
}