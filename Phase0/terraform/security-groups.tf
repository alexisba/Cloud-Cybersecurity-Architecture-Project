resource "aws_security_group" "application" {
  name        = "thingsboard-dev-app-sg"
  description = "ThingsBoard application security group"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "thingsboard-dev-app-sg"
  }
}

resource "aws_security_group" "database" {
  name        = "thingsboard-dev-db-sg"
  description = "PostgreSQL database security group"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "thingsboard-dev-db-sg"
  }
}

resource "aws_vpc_security_group_egress_rule" "application" {
  security_group_id = aws_security_group.application.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
  description       = "Baseline outbound connectivity"
}

resource "aws_vpc_security_group_ingress_rule" "postgresql" {
  security_group_id            = aws_security_group.database.id
  referenced_security_group_id = aws_security_group.application.id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
  description                  = "PostgreSQL access from ThingsBoard"
}
