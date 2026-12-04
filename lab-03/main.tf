provider "aws" {
    region = "eu-central-1"
}

resource "aws_ssm_parameter" "new_name" {
    type = "String"
    tier = "Standard"
    name = "/lab3/app_secret"
    value = "tajne-haslo-123"
}

resource "aws_ssm_parameter" "temp_secret" {
    type = "String"
    tier = "Standard"
    name = "/lab3/temp_secret"
    value = "tymczasowy-sekret"
}

moved {
    from = aws_ssm_parameter.old_name
    to = aws_ssm_parameter.new_name
}