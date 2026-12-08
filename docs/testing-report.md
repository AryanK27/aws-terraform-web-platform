# D3-05 - End-to-End Testing Report
## Project Information

- **Project:** AWS Terraform Web Platform
- **Environment:** Development
- **AWS Region:** ap-south-1
- **Testing Status:** Completed
- **Date:** 08 December 2026

## 1. Infrastructure Verification

| Component | Expected Result | Actual Result | Status |
|---|---|---|---|
| VPC | Available, CIDR 10.0.0.0/16 | Available | PASS |
| Subnets | 4 subnets available | 4 verified | PASS |
| Internet Gateway | Attached to project VPC | Attached | PASS |
| Route Tables | Correct public/private routes | Verified | PASS |
| Security Group | HTTP open, SSH restricted | Verified | PASS |
| EC2 Instance | Running | Running | PASS |
| Website | HTTP 200 response | HTTP 200 | PASS |

## 2. IAM and S3 Verification

| Test | Expected Result | Actual Result | Status |
|---|---|---|---|
| EC2 IAM Role | Instance assumes project role | Verified using STS | PASS |
| S3 Authorized Access | Read permitted object | Successful | PASS |
| S3 Unauthorized Access | Access denied outside allowed prefix | Tested; denial reported | PASS* |
| S3 Encryption | AES256 enabled | AES256 | PASS |
| S3 Versioning | Enabled | Enabled | PASS |
| S3 Public Access Block | All four protections enabled | All true | PASS |

*Unauthorized access test was reported as completed; retain the terminal output as supporting evidence.*

## 3. CloudWatch Verification

| Component | Actual Result | Status |
|---|---|---|
| CloudWatch Log Group | `/aws/ec2/web-platform` exists | PASS |
| CPU Alarm | Threshold 80%, evaluation periods 2, period 300 seconds | PASS |
| CPU Alarm State | OK | PASS |

**Note:** The CloudWatch Log Group exists, but EC2 log delivery has not yet been configured or verified.

## 4. Terraform Verification

| Test | Actual Result | Status |
|---|---|---|
| Terraform Init | Successfully initialized | PASS |
| Terraform State List | Resources listed successfully | PASS |
| Terraform Apply | 0 added, 1 changed, 0 destroyed | PASS |
| Final Terraform Plan | No changes detected | PASS |

## 5. Final Result

End-to-end infrastructure verification was completed successfully.

The AWS resources were checked against the Terraform configuration. The final Terraform plan confirmed that the deployed infrastructure matches the configuration.

**Overall Result: PASSED**

