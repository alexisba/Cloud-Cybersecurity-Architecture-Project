data "aws_caller_identity" "current" {}

output "aws_account_id" {
  description = "Authenticated AWS account"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_identity_arn" {
  description = "Authenticated AWS identity"
  value       = data.aws_caller_identity.current.arn
}
