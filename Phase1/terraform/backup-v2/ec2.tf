
resource "aws_instance" "thingsboard" {

  ami           = "ami-0b92bdcfa7dd98e86"
  instance_type = "t3.large"

  subnet_id = aws_subnet.application.id

  associate_public_ip_address = false

  vpc_security_group_ids = [
    aws_security_group.application.id
  ]

  iam_instance_profile = aws_iam_instance_profile.thingsboard.name

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    encrypted             = true
    delete_on_termination = true
  }

  credit_specification {
    cpu_credits = "standard"
  }

  depends_on = [
    aws_route.application_nat,
    aws_iam_role_policy_attachment.ssm,
    aws_db_instance.thingsboard
  ]

  tags = {
    Name = "thingsboard-dev-ec2"
  }
}

output "ec2_instance_id" {
  value = aws_instance.thingsboard.id
}

output "ec2_private_ip" {
  value = aws_instance.thingsboard.private_ip
}
