
terraform {
  required_version = ">= 1.5.0"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "development"
}

locals {
  project_name = "devsecops-learning"
}

output "project_info" {
  value = "${local.project_name}-${var.environment}"
}
