variable "env_name" {
  type = string
}

variable "fail" {
  type    = bool
  default = false
}

resource "terraform_data" "env" {
  input = var.env_name

  lifecycle {
    precondition {
      condition     = !var.fail
      error_message = "No.12 validation: intentional failure"
    }
  }
}

output "env_name" {
  value = terraform_data.env.output
}
