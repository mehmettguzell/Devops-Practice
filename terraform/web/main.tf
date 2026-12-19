terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region              = "eu-north-1"
  allowed_account_ids = [var.lab_account_id]
}

resource "aws_vpc" "web" {
  cidr_block = "10.42.0.0/16"
  tags = {
    Name = "web-terraform"
  }
}

output "vpc_id" {
  value = aws_vpc.web.id
}

resource "aws_internet_gateway" "web" {
  vpc_id = aws_vpc.web.id
}

resource "aws_route_table" "web" {
  vpc_id = aws_vpc.web.id  
}

resource "aws_route" "internet" {
  gateway_id = aws_internet_gateway.web.id
  route_table_id = aws_route_table.web.id
  destination_cidr_block = "0.0.0.0/0"
}

resource "aws_route_table_association" "subnet_a" {
  subnet_id = aws_subnet.a.id
  route_table_id = aws_route_table.web.id
}