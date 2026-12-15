# Day 9 – LocalStack and S3 Simulation

## Objective
Run a local AWS S3-compatible service using LocalStack and validate basic object-storage operations without creating real AWS resources.

## Environment
- Docker Compose
- LocalStack (Hobby plan)
- AWS CLI
- S3 endpoint: http://localhost:4566
- Bucket: cloudforge-artifacts
- Region: us-east-1
- Credentials: Local dummy credentials only

## Implementation
- Added LocalStack as a service in `compose.yaml`.
- Configured the S3 service on port `4566`.
- Stored the LocalStack authentication token in the root `.env` file.
- Kept `.env` out of Git using the repository's ignore rules.
- Created the `cloudforge-artifacts` bucket.

## Validation
- LocalStack health endpoint reported S3 as available.
- Created and uploaded `artifacts/cloudforge-s3-test.txt`.
- Listed the uploaded object using AWS CLI.
- Downloaded the object to `artifacts/downloaded/cloudforge-s3-test.txt`.
- Compared the original and downloaded files using `diff`; no differences were reported.
- Recreated the bucket and uploaded the test object again after a LocalStack restart.

## Persistence Limitation
Persistence across container restarts was not successfully verified with the current LocalStack Hobby setup. The state directory remained empty and the bucket had to be recreated after restart. This is recorded as a limitation, not as a completed persistence test.

## Cost and Safety
- No real AWS resources were created.
- No real AWS credentials were used.
- The LocalStack token is stored locally in `.env` and must never be committed.
- No paid cloud deployment is part of this exercise.

## Day 9 Outcome
S3 bucket creation, object upload, object listing, download, and file-integrity validation completed successfully. Persistence across restarts remains an explicitly documented limitation.
