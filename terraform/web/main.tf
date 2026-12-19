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