# Lab 02: variables and for_each

**Task:** create several SSM parameters from one list instead of copying the resource block.

**Concepts**
- input variables with a type and a default (`variables.tf`)
- `for_each` + `toset()` and `each.value`
- how resources created by `for_each` show up in state (`terraform state list`)