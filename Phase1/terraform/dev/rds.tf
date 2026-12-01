
resource "aws_db_subnet_group" "thingsboard" {
  name = "thingsboard-dev-db-subnet-group"

  subnet_ids = [
    aws_subnet.database.id,
    aws_subnet.database_b.id
  ]
}

resource "aws_db_parameter_group" "thingsboard" {
  name   = "thingsboard-dev-postgres16"
  family = "postgres16"

  parameter {
    name  = "rds.force_ssl"
    value = "1"
  }
}

resource "aws_db_instance" "thingsboard" {
  identifier = "thingsboard-dev-postgres"

  snapshot_identifier = "thingsboard-dev-postgres-v3"

  instance_class    = "db.t4g.medium"
  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_subnet_group_name   = aws_db_subnet_group.thingsboard.name
  parameter_group_name   = aws_db_parameter_group.thingsboard.name
  vpc_security_group_ids = [aws_security_group.database.id]

  availability_zone   = "us-east-1a"
  publicly_accessible = false
  multi_az            = false
  port                = 5432

  backup_retention_period  = 1
  deletion_protection      = false
  skip_final_snapshot      = true
  delete_automated_backups = true

  monitoring_interval             = 0
  performance_insights_enabled    = false
  enabled_cloudwatch_logs_exports = []

  tags = {
    Name = "thingsboard-dev-postgres"
  }
}

output "rds_endpoint" {
  value = aws_db_instance.thingsboard.address
}
