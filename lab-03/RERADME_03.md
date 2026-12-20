# Lab 03: renaming without destroying (moved block)

**Task:** rename a resource in the code without Terraform deleting and recreating it.

**Concepts**
- the resource address (`type.name`) is how Terraform tracks a resource in state
- changing the name alone = destroy + create in `terraform plan`
- `moved { from = ... to = ... }` tells Terraform it's the same resource

> The parameter values here are dummy placeholders, not real secrets.
