variable "param_names" {
    description = "List of SSM parameters to be created"
    type = list(string)
    default = ["api_timeout", "feature_flag"]
}