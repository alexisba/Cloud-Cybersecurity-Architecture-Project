variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "us-east-1"
}

variable "aws_account_id" {
  description = "Authorized AWS DEV account"
  type        = string
  default     = "625331649044"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "thingsboard"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
