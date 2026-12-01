resource "aws_db_subnet_group" "main" {
  name = "thingsboard-dev-db-subnet-group"

  subnet_ids = [
    aws_subnet.database_a.id,
    aws_subnet.database_b.id
  ]

  tags = {
    Name = "thingsboard-dev-db-subnet-group"
  }
}

resource "aws_db_instance" "postgresql" {
  identifier     = "thingsboard-dev-postgresql"
  engine         = "postgres"
  engine_version = "16"
  instance_class = "db.t4g.micro"

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "thingsboard"
  username = "tbadmin"
  port     = 5432

  manage_master_user_password = true

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.database.id]

  availability_zone   = "us-east-1a"
  multi_az            = false
  publicly_accessible = false

  backup_retention_period = 1
  deletion_protection     = false
  skip_final_snapshot     = true

  tags = {
    Name = "thingsboard-dev-postgresql"
  }
}
