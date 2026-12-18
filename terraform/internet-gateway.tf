
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "Secure-AWS-Internet-Gateway"
    Environment = "Development"
    Project     = "Secure-AWS-WebServer"
  }
}
