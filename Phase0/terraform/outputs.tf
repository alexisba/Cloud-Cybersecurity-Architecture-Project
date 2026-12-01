data "aws_caller_identity" "current" {}

output "aws_account_id" {
  description = "Authenticated AWS account"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_identity_arn" {
  description = "Authenticated AWS identity"
  value       = data.aws_caller_identity.current.arn
}

output "rds_endpoint" {
  description = "PostgreSQL connection endpoint"
  value       = aws_db_instance.postgresql.endpoint
}

output "rds_secret_arn" {
  description = "RDS managed master credentials secret ARN"
  value       = aws_db_instance.postgresql.master_user_secret[0].secret_arn
}
