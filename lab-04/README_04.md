# Lab 04: count, data sources and a small VPC

**Task:** build a VPC with two public subnets in different availability zones.

**Concepts**
- `data "aws_availability_zones"` to read AZs instead of hardcoding them
- `count` and `count.index` to create two subnets and two route table associations
- `cidrsubnet()` to split the VPC range into subnets
- internet gateway, route table and a security group rule