# Terraform Multi-Block / Multi-File Configuration

## 1. What is Multi-Block / Multi-File Configuration?

Terraform automatically loads and merges **all** `.tf` files inside the root working directory as a single configuration. This folder demonstrates splitting multiple blocks across separate files: `first.tf` and `second.tf`.

## 2. Why split blocks across multiple files?

As configurations grow, keeping everything in one file becomes hard to maintain. Splitting blocks into logical files (such as `provider.tf`, `variables.tf`, `main.tf`, `outputs.tf`) improves readability and collaboration while behaving identically to a single-file setup.

## 3. Files in this Folder

`first.tf`:

```hcl
output "first_block" {
  value = "first block"
}
```

`second.tf`:

```hcl
output "second_block" {
  value = "second block"
}
```

## 4. How does it work?

1. When you run `terraform plan` or `terraform apply`, Terraform scans all `.tf` files in the current directory in alphabetical order.
2. Blocks in `first.tf` and `second.tf` are combined into one dependency graph.
3. File names do not change execution order; Terraform resolves dependencies automatically.
4. Duplicate blocks of the same type and name across different files are not allowed and will raise an error.

## 5. Important Commands

```bash
# Initialize directory
terraform init

# Preview both outputs together
terraform plan

# Apply and display both outputs
terraform apply -auto-approve

# View individual or all outputs
terraform output
terraform output first_block
terraform output second_block
```

## 6. Interview Questions

**Q1. Does Terraform execute `.tf` files in alphabetical order?**
Terraform loads all `.tf` files in the directory as a single module and builds a dependency graph (DAG). Execution order is determined by resource/value dependencies, not filename order.

**Q2. Does Terraform recursively load `.tf` files inside subdirectories?**
No. Terraform only loads `.tf` files in the top-level working directory unless subdirectories are explicitly referenced via `module` blocks.
