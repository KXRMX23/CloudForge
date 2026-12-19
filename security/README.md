# Container Security Scanning

## Day 16 - Trivy Vulnerability Assessment

- Scanner: Trivy
- Target: cloudforge-backend:latest
- Scope: OS packages and application dependencies
- Scan date: 2026-12-17

## Remediation

- Updated npm to 12.2.3 in the production image.
- Updated Debian zlib1g to 1:1.2.13.dfsg-1+deb12u1.
- Rebuilt the Docker image without cache.
- Verified the backend container health.
- Resolved the critical cross-spawn dependency finding.

## Remaining Finding

CVE-2023-45853 is still reported against zlib1g as CRITICAL.

Debian Bookworm marks this issue as not applicable to its packaged zlib implementation. No separate MiniZip packages are installed.

This finding is documented as a scanner residual and is not silently suppressed.

## Final Scan Summary

| Target | Total | Critical |
|---|---:|---:|
| Debian OS | 264 | 1 |
| Node.js dependencies | 29 | 0 |
| Go binary | 32 | 0 |

Full scan output: reports/trivy-scan.txt

## Day 17 – Checkov Terraform Security Scanning

- Scanner: Checkov
- Target: Terraform configuration
- Scope: Terraform security misconfiguration checks
- Report: reports/checkov-scan.json
- Scan date: 2026-12-19

### Security Improvements
- Enabled S3 public access blocking.
- Enabled S3 bucket versioning.
- Configured lifecycle expiration and incomplete multipart upload cleanup.
- Enabled server-side encryption using AWS KMS.
- Configured S3 access logging.

### Scan Results
- Passed: 29
- Failed: 4
- Skipped: 0
- Access logging: Configured and validated.

### Accepted Findings
- Cross-region replication is excluded because this project uses a single-region LocalStack simulation.
- S3 event notifications are excluded because no event-driven artifact workflow is currently required.
- Both exclusions affect the artifacts bucket and access logs bucket.

These findings are documented as intentional scope exclusions.
No real AWS resources were provisioned.
