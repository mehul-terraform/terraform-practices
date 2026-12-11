# Terraform Hello World

## 1. What is this example?

This folder contains the minimal Terraform configuration (`hello.tf`) using a single `output` block to print `"Hello Terraform"` without creating any cloud resources or requiring external providers.

## 2. Why start with an `output` block?

An `output` block lets you verify that Terraform is installed correctly, inspect how HCL syntax works, and practice the core `init` -> `plan` -> `apply` lifecycle locally before provisioning real infrastructure.

## 3. Configuration (`hello.tf`)

```hcl
output "hello" {
  value = "Hello Terraform"
}
```

## 4. How does it work?

1. Terraform reads all `.tf` files in the current working directory (`hello.tf`).
2. `terraform init` prepares the directory (no providers are needed here).
3. `terraform plan` shows the output change (`+ hello = "Hello Terraform"`).
4. `terraform apply` evaluates the `output` block and displays `hello = "Hello Terraform"` while recording the output in `terraform.tfstate`.

## 5. Important Commands

```bash
# Initialize working directory
terraform init

# Preview planned output
terraform plan

# Apply configuration and print output
terraform apply -auto-approve

# Read stored output directly from state
terraform output hello
```

## 6. Interview Questions

**Q1. Do you need a `provider` block to run a Terraform configuration that only contains `output` blocks?**
No. Built-in `output`, `variable`, and `locals` blocks are evaluated by Terraform Core without requiring a provider plugin.

**Q2. What file extension does Terraform expect for HCL configurations?**
`.tf` (or `.tf.json` for JSON-formatted configurations).
