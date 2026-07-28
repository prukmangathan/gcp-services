variable "account_id" {
  type = string
}

variable "display_name" {
  type = string
}

variable "description" {
  type    = string
  default = "Service account created via Terraform"
}

variable "project_id" {
  type = string
}