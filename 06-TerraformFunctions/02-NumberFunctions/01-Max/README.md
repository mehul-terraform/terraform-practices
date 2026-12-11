# Terraform `max()` Function

## 1. What is `max()`?

`max(number1, number2, ...)` takes one or more numbers and returns the greatest number among them.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "numbers" {
  type    = list(number)
  default = [10, 25, 50, 15, 40, 80]
}
```

`max.tf`:

```hcl
output "maximum_number" {
  value = max("var.numbers...")
}
```

> **Note:** In `max.tf`, `"var.numbers..."` is currently quoted as a string literal, which will fail numeric evaluation. Remove the quotes to pass the expanded list properly:
> ```hcl
> output "maximum_number" {
>   value = max(var.numbers...)
> }
> ```

## 3. Expected Output (with `max(var.numbers...)`)

```text
maximum_number = 80
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```
