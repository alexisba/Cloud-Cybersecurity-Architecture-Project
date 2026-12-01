# Application Security Group
resource "aws_security_group" "application" {
  name        = "thingsboard-dev-app-sg"
  description = "ThingsBoard application security group"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "thingsboard-dev-app-sg"
  }
}

# Database Security Group
resource "aws_security_group" "database" {
  name        = "thingsboard-dev-db-sg"
  description = "PostgreSQL database security group"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "thingsboard-dev-db-sg"
  }
}

# RDS inbound: PostgreSQL from application only
resource "aws_vpc_security_group_ingress_rule" "postgresql" {
  security_group_id            = aws_security_group.database.id
  referenced_security_group_id = aws_security_group.application.id
  description                  = "PostgreSQL from ThingsBoard"
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
}

# Application outbound: PostgreSQL
resource "aws_vpc_security_group_egress_rule" "app_to_database" {
  security_group_id            = aws_security_group.application.id
  referenced_security_group_id = aws_security_group.database.id
  description                  = "ThingsBoard to PostgreSQL"
  from_port                    = 5432
  to_port                      = 5432
  ip_protocol                  = "tcp"
}

# Application outbound: HTTPS
resource "aws_vpc_security_group_egress_rule" "app_https" {
  security_group_id = aws_security_group.application.id
  description       = "HTTPS for updates and AWS services"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  to_port           = 443
  ip_protocol       = "tcp"
}

# Application outbound: HTTP
resource "aws_vpc_security_group_egress_rule" "app_http" {
  security_group_id = aws_security_group.application.id
  description       = "HTTP for package repositories"
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
}
