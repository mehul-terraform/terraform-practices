# Terraform Installation on Linux

## 1. Overview

On Linux distributions (Ubuntu, Debian, RHEL, CentOS, Fedora, Amazon Linux), Terraform can be installed using HashiCorp's official package repositories or by downloading the pre-compiled binary directly.

## 2. Installation on Ubuntu / Debian

1. Update the package index and install prerequisites (`gnupg`, `software-properties-common`, `curl`).
2. Add HashiCorp's GPG signing key.
3. Register the official HashiCorp `apt` repository.
4. Update `apt` and install `terraform`.

```bash
sudo apt-get update && sudo apt-get install -y gnupg software-properties-common curl

curl -fsSL https://apt.releases.hashicorp.com/gpg | \
  sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
  https://apt.releases.hashicorp.com $(lsb_release -cs) main" | \
  sudo tee /etc/apt/sources.list.d/hashicorp.list

sudo apt-get update && sudo apt-get install -y terraform
```

## 3. Installation on RHEL / CentOS / Fedora

```bash
sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo yum -y install terraform
```

For Fedora, use `dnf`:

```bash
sudo dnf install -y dnf-plugins-core
sudo dnf config-manager --add-repo https://rpm.releases.hashicorp.com/fedora/hashicorp.repo
sudo dnf -y install terraform
```

## 4. Manual Binary Installation

```bash
curl -LO https://releases.hashicorp.com/terraform/1.12.0/terraform_1.12.0_linux_amd64.zip
unzip terraform_1.12.0_linux_amd64.zip
sudo mv terraform /usr/local/bin/
rm terraform_1.12.0_linux_amd64.zip
```

## 5. Verification Commands

```bash
terraform version
which terraform
terraform -install-autocomplete
```
