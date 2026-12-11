# Terraform Installation on macOS

## 1. Overview

On macOS (both Apple Silicon and Intel Macs), Homebrew (`brew`) is the recommended way to install and upgrade Terraform using HashiCorp's official tap.

## 2. Installation Using Homebrew

1. Add the HashiCorp Homebrew tap.
2. Install Terraform from the tap.
3. Verify the installed version.

```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

To upgrade later:

```bash
brew update
brew upgrade hashicorp/tap/terraform
```

## 3. Manual Binary Installation

For Apple Silicon (`arm64`) or Intel (`amd64`):

```bash
# Replace darwin_arm64 with darwin_amd64 on Intel Macs
curl -LO https://releases.hashicorp.com/terraform/1.12.0/terraform_1.12.0_darwin_arm64.zip
unzip terraform_1.12.0_darwin_arm64.zip
sudo mv terraform /usr/local/bin/
rm terraform_1.12.0_darwin_arm64.zip
```

## 4. Verification Commands

```bash
terraform version
which terraform
terraform -install-autocomplete
```
