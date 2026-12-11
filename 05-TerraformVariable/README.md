# Terraform Variables

## 1. What are Terraform Variables?

Terraform input variables (`variable` blocks) allow you to parameterize configurations so values can be supplied dynamically without hardcoding them inside resource or output blocks.

## 2. Why do we need Variables?

Variables make Terraform configurations reusable across environments (`dev`, `stage`, `prod`), prevent accidental exposure of sensitive values in source code, and simplify bulk updates.

## 3. Topics Covered in this Folder

| Subfolder | Concept |
|---|---|
| `01-TerraformVariablesExamples` | Basic interactive variable usage across single and multiple blocks |
| `02-PassVariableValue` | Passing values via CLI flags (`-var`) |
| `03-DefaultVariable` | Defining fallback values with `default` |
| `04-MultiVariable` | Managing multiple input variables together |
| `05-TypesOfVariable` | Primitive and complex variable type constraints |
| `06-ListVariable` | Working with `list` type variables and indexing |
| `07-MapVariable` | Working with `map(string)` key-value variables |

## 4. Variable Precedence (Lowest to Highest)

1. Environment variables (`TF_VAR_<name>`)
2. `terraform.tfvars` file
3. `terraform.tfvars.json` file
4. Any `*.auto.tfvars` or `*.auto.tfvars.json` files (lexical order)
5. `-var` and `-var-file` flags on the command line (last one wins)

## 5. Important Commands

```bash
# Interactive prompt when no value or default is set
terraform plan

# Pass variable directly via CLI
terraform plan -var="username=myexample"

# Pass variable using a custom tfvars file
terraform plan -var-file="dev.tfvars"
```

## 6. Interview Questions

**Q1. What happens if a variable has no `default` and no value is provided?**
Terraform prompts interactively for the value during `plan` or `apply` (or fails if `-input=false` is passed).

**Q2. What is the difference between `variable` and `locals`?**
`variable` defines external inputs passed into a module, whereas `locals` defines internal computed constants/expressions scoped within the module.
