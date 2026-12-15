# Day 10 – Terraform and LocalStack Integration

## Objective
Integrate Terraform with LocalStack and provision an S3 bucket using Infrastructure as Code without creating real AWS resources.

## Architecture
- Terraform
- HashiCorp AWS Provider v6.75.0
- LocalStack S3
- AWS CLI
- Docker Compose

## Implementation
- Created an isolated Terraform environment:
  terraform/environments/localstack-s3
- Configured the AWS provider with LocalStack endpoint:
  http://localhost:4566
- Used dummy local AWS credentials.
- Enabled S3 path-style addressing.
- Created an S3 bucket using Terraform:
  cloudforge-terraform-artifacts
- Maintained an independent Terraform state.

## Validation
- terraform init completed successfully.
- terraform validate passed.
- terraform plan showed only one resource to create.
- terraform apply created the S3 bucket successfully.
- Terraform state confirmed aws_s3_bucket.cloudforge_artifacts.
- AWS CLI listed the Terraform-created bucket.
- Uploaded cloudforge-s3-test.txt successfully.
- Downloaded the object successfully.
- Compared original and downloaded files using diff; no differences were found.
- Final terraform plan reported no changes.

## Cost and Safety
- No real AWS resources were created.
- No real AWS credentials were used.
- All provisioning was performed against LocalStack.
- The existing Docker Terraform environment was kept separate.

## Outcome
Successfully provisioned and verified an S3 bucket through Terraform against LocalStack. Demonstrated Infrastructure as Code, isolated Terraform state, and end-to-end S3 object operations.
