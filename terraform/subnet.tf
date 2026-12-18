
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "Secure-AWS-Public-Subnet"
    Environment = "Development"
    Project     = "Secure-AWS-WebServer"
    Type        = "Public"
  }
}

resource "aws_subnet" "private" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name        = "Secure-AWS-Private-Subnet"
    Environment = "Development"
    Project     = "Secure-AWS-WebServer"
    Type        = "Private"
  }
}
