# Retrieve official Ubuntu 24.04 LTS AMI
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

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# ThingsBoard application server
resource "aws_instance" "thingsboard" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.large"

  subnet_id                   = aws_subnet.application.id
  associate_public_ip_address = false

  vpc_security_group_ids = [
    aws_security_group.application.id
  ]

  iam_instance_profile = aws_iam_instance_profile.thingsboard.name

  monitoring = false

  # Enforce IMDSv2
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
    instance_metadata_tags      = "disabled"
  }

  # Encrypted root volume
  root_block_device {
    volume_size           = 30
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true
  }

  credit_specification {
    cpu_credits = "standard"
  }

  depends_on = [
    aws_route.application_nat,
    aws_iam_role_policy_attachment.ssm
  ]

  tags = {
    Name = "thingsboard-dev-app"
  }
}

output "ec2_instance_id" {
  value = aws_instance.thingsboard.id
}

output "ec2_private_ip" {
  value = aws_instance.thingsboard.private_ip
}
