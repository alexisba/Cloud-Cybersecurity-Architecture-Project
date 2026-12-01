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

output "ec2_instance_id" {
  description = "ThingsBoard EC2 instance ID"
  value       = aws_instance.thingsboard.id
}

output "ec2_private_ip" {
  description = "ThingsBoard EC2 private IP"
  value       = aws_instance.thingsboard.private_ip
}
