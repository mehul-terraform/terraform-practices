# Terraform `abs()` Function

## 1. What is `abs()`?

`abs(number)` returns the absolute (non-negative) value of a given number. If the number is negative, its minus sign is removed; if positive or zero, it is returned unchanged.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "number" {
  type    = number
  default = -100
}
```

`abs.tf`:

```hcl
output "absolute_value" {
  value = abs(var.number)
}
```

## 3. Expected Output

```text
absolute_value = 100
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve

# Test with another negative value
terraform plan -var="number=-42.5"
```
