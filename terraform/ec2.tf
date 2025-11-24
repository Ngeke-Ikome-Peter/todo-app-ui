# EC2 - Jenkins server
resource "aws_instance" "jenkins_server" {
  ami                         = "ami-053b0d53c279acc90"  # Ubuntu 22.04
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnet.id
  key_name                    = var.key_pair_name
  vpc_security_group_ids      = [aws_security_group.main_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-jenkins"
  }
}

# EC2 - App server
resource "aws_instance" "app_server" {
  ami                         = "ami-053b0d53c279acc90"  # Ubuntu 22.04
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_subnet.id
  key_name                    = var.key_pair_name
  vpc_security_group_ids      = [aws_security_group.main_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-app"
  }
}

