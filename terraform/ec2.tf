
resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web.id]

  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  associate_public_ip_address = true

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 8
    encrypted             = true
    delete_on_termination = true
  }

  user_data = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx

              echo "<h1>Secure AWS Web Server</h1>" > /var/www/html/index.html
              echo "<p>Deployed using Terraform</p>" >> /var/www/html/index.html
              EOF

  tags = {
    Name        = "Secure-AWS-Web-Server"
    Environment = "Development"
    Project     = "Secure-AWS-WebServer"
  }
}
