# Terraform `min()` Function

## 1. What is `min()`?

`min(number1, number2, ...)` takes one or more numbers and returns the smallest number among them. When given a `list(number)`, use the `...` expansion operator (`min(var.number...)`) to unpack the list elements into individual arguments.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "number" {
  type    = list(number)
  default = [10, 25, 50, 1, 15, 40, 80]
}
```

`min.tf`:

```hcl
output "minimum_number" {
  value = min(var.number...)
}
```

## 3. Expected Output

```text
minimum_number = 1
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve

# Override list via CLI
terraform plan -var="number=[5,12,3,99]"
```
