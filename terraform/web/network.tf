resource "aws_subnet" "a" {
  vpc_id            = aws_vpc.web.id
  availability_zone = "eu-north-1a"
  cidr_block        = "10.42.1.0/24"

  tags = {
    Name = "web-terraform-subnet-a"
  }
}

resource "aws_subnet" "b" {
  vpc_id            = aws_vpc.web.id
  availability_zone = "eu-north-1b"
  cidr_block        = "10.42.2.0/24"
  
  tags = {
    Name = "web-terraform-subnet-b"
  }
}