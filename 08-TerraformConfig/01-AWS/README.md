# AWS Configuration for Terraform

## 1. Overview

The Terraform AWS provider looks for credentials in a standard order: explicit provider attributes (not recommended), environment variables (`AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`), shared credentials/config files (`~/.aws/credentials`, `~/.aws/config`), IAM Identity Center (SSO), or EC2/ECS instance metadata roles.

## 2. Setup Steps

### Option A: Configure Using AWS CLI

```bash
# Install AWS CLI and configure a profile
aws configure

# Verify authenticated identity
aws sts get-caller-identity
```

### Option B: Use Environment Variables

```bash
# Linux / macOS
export AWS_ACCESS_KEY_ID="your-access-key"
export AWS_SECRET_ACCESS_KEY="your-secret-key"
export AWS_DEFAULT_REGION="ap-south-1"
```

```powershell
# Windows PowerShell
$env:AWS_ACCESS_KEY_ID = "your-access-key"
$env:AWS_SECRET_ACCESS_KEY = "your-secret-key"
$env:AWS_DEFAULT_REGION = "ap-south-1"
```

### Option C: AWS IAM Identity Center (SSO)

```bash
aws configure sso
aws sso login --profile dev-profile
export AWS_PROFILE=dev-profile
```

## 3. Files in this Folder

- `.terraform.lock.hcl`: Dependency lock file recording the exact `hashicorp/aws` provider version and checksums selected during `terraform init`.
