resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.30.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "thingsboard-dev-public-1a"
  }
}

resource "aws_subnet" "application" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.30.10.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "thingsboard-dev-app-private-1a"
  }
}

resource "aws_subnet" "database_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.30.30.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "thingsboard-dev-db-private-1a"
  }
}

resource "aws_subnet" "database_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.30.31.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "thingsboard-dev-db-private-1b"
  }
}
