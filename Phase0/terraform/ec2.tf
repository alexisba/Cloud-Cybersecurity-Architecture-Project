data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "thingsboard" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.large"

  subnet_id                   = aws_subnet.application.id
  associate_public_ip_address = false
  vpc_security_group_ids      = [aws_security_group.application.id]

  iam_instance_profile = "thingsboard-ec2-ssm-role"

  root_block_device {
    volume_size           = 30
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name = "thingsboard-dev-ec2"
  }

  depends_on = [
    aws_route_table_association.application
  ]
}
