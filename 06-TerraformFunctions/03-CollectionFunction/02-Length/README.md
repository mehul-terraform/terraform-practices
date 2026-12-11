# Terraform `length()` Function

## 1. What is `length()`?

`length(value)` returns the number of elements in a list, set, map, or tuple, or the number of characters in a string. It is frequently used with `count` (for example, `count = length(var.subnets)`) to dynamically scale resources.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "length" {
  type    = list(string)
  default = ["dev", "uat", "stage", "prod"]
}
```

`length.tf`:

```hcl
output "length" {
  value = length(var.length)
}
```

## 3. Expected Output

```text
length = 4
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```
