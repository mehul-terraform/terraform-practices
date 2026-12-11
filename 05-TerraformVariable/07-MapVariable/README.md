# Map Variables in Terraform

## 1. What is a Map Variable?

A `map` variable in Terraform stores a collection of key-value pairs where keys are strings and values share a declared type (such as `map(string)`). Values are accessed by key using `var.map_name["key"]`.

## 2. Why use Map Variables?

Maps group related attributes (like environment settings, resource tags, or AMI IDs per region) into a single structured variable instead of creating separate variables for every field.

## 3. Files in this Folder

`variable.tf`:

```hcl
variable "employee" {
  type = map(string)

  default = {
    name       = "User1"
    role       = "DevOpsEngineer"
    department = "IT"
    location   = "USA"
  }
}
```

`map.tf`:

```hcl
output "employee_name" {
  value = var.employee["name"]
}

output "employee_role" {
  value = var.employee["role"]
}

output "employee_department" {
  value = var.employee["department"]
}

output "employee_location" {
  value = var.employee["location"]
}
```

## 4. How does it work?

1. `variable "employee"` enforces `type = map(string)` and supplies four default key-value pairs.
2. Each `output` block in `map.tf` looks up a specific key (`name`, `role`, `department`, `location`) using bracket notation.
3. Accessing a missing key throws an error unless you use the `lookup(var.employee, "key", "fallback")` function.

## 5. Important Commands

```bash
# Preview using default map values
terraform plan

# Override map variable via CLI
terraform plan -var='employee={name="Alice",role="SRE",department="Cloud",location="India"}'

# Apply configuration
terraform apply -auto-approve
```

## 6. Interview Questions

**Q1. What happens if you look up a key that does not exist in a map using `var.employee["age"]`?**
Terraform fails with an error (`Invalid index`). Use `lookup(var.employee, "age", "N/A")` when keys are optional.

**Q2. What is the difference between `map(string)` and `object({...})`?**
`map(string)` allows arbitrary keys where every value must be a `string`. `object({...})` defines a fixed schema of named attributes that can have different types.
