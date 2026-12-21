# Sehati Clinic Group — Antre Infrastructure Repository

This repository defines the AWS infrastructure of the **Antre** clinic queue platform for the **LKS Jawa Timur Cloud Computing 2027 (practice)** module *Infrastructure as Code & Automation*, using modular Terraform and GitHub Actions.

> The modules in `modules/` were written by a previous engineer and contain **intentional bugs and missing resources**. You must find and fix the bugs, and write the missing resources from scratch, until the infrastructure matches the module specification.

## Prerequisites

1. Manually create an S3 bucket named `lks-antre-tfstate-<YourCity-YourName>` in `us-east-1` with **Versioning enabled**.
2. Add the required GitHub Secrets to this repository:
   - `AWS_ACCOUNT_ID`
   - `AWS_REGION` (`us-east-1`)
   - `AWS_ACCESS_KEY_ID`
   - `AWS_SECRET_ACCESS_KEY`
   - `AWS_SESSION_TOKEN`
   - `DB_PASSWORD`

## Repository Structure

| Path | Notes |
| ---- | ----- |
| `backend.tf` | S3 remote state configuration (`TODO`) |
| `providers.tf` | Provider and default tags |
| `variables.tf` | Pre-architected input variables — **do not modify** |
| `main.tf` | Root module wiring — **do not modify** |
| `outputs.tf` | Pre-architected outputs — **do not modify** |
| `modules/` | `network`, `security`, `database`, `cache`, `messaging`, `dynamodb`, `storage`, `ecr`, `alb`, `ssm`, `ecs`, `monitoring` — fix and complete here |
| `.github/workflows/deploy.yml` | Terraform CI/CD workflow (`TODO`) |
| `.github/workflows/classroom.yml` | Autograder — **do not modify** (nor `.github/classroom/`, `.github/scripts/`) |

## Tasks

Search for every `TODO:` comment across the repository and complete it. Then compare **every module** with the module specification: not every bug is marked with a comment.

```bash
terraform fmt -recursive
terraform init -backend=false && terraform validate
```

Push to `main` to run `deploy.yml` (plan + apply) and the autograder.

## AWS Academy Learner Lab Note

AWS Academy's Organization Service Control Policy (SCP) explicitly blocks `s3:GetBucketObjectLockConfiguration`, which the Terraform `aws_s3_bucket` resource calls during state refresh. For that reason, `modules/storage/main.tf` provisions the assets bucket shell via `aws_cloudformation_stack` and exposes it through `data.aws_s3_bucket.assets` — keep that shell and attach your encryption and lifecycle resources to `data.aws_s3_bucket.assets.id`.

