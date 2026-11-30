provider "aws" {
    region = "eu-central-1"
}

resource "aws_ssm_parameter" "test_ssm_parameter" {
    for_each = toset(var.param_names)

    name = "/lab2/${each.value}"
    type = "String"
    value = "placeholder"
    tier = "Standard"
}