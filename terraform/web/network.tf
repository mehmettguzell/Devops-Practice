resource "aws_subnet" "a" {
  vpc_id            = aws_vpc.web.id
  availability_zone = "eu-north-1a"
  cidr_block        = "10.42.1.0/24"

  tags = {
    Name = "web-terraform-a"
  }

}