# Terraform Collection Functions

## 1. Overview

Collection functions inspect, search, transform, and combine Terraform collections (`list`, `map`, `set`, `tuple`, `object`).

## 2. Functions Covered in this Folder

| Folder | Function | Purpose |
|---|---|---|
| `01-Index` | `index(list, value)` | Finds the zero-based index of a value in a list |
| `02-Length` | `length(collection)` | Returns the number of elements in a list, map, or string |

## 3. Other Useful Collection Functions

| Function | Example | Result |
|---|---|---|
| `contains(list, val)` | `contains(["dev", "prod"], "prod")` | `true` |
| `concat(l1, l2)` | `concat(["a"], ["b", "c"])` | `["a", "b", "c"]` |
| `distinct(list)` | `distinct(["a", "a", "b"])` | `["a", "b"]` |
| `merge(m1, m2)` | `merge({a = 1}, {b = 2})` | `{a = 1, b = 2}` |
| `keys(map)` / `values(map)` | `keys({a = 1, b = 2})` | `["a", "b"]` |
