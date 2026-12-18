
resource "aws_iam_role" "ec2_role" {
  name = "Secure-AWS-EC2-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name        = "Secure-AWS-EC2-Role"
    Environment = "Development"
    Project     = "Secure-AWS-WebServer"
  }
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "ec2_profile" {
  name = "Secure-AWS-EC2-Profile"
  role = aws_iam_role.ec2_role.name

  tags = {
    Name    = "Secure-AWS-EC2-Profile"
    Project = "Secure-AWS-WebServer"
  }
}
