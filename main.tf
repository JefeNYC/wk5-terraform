# This is the code for VPC

resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16" // class B 65K
  tags = {
    Name = "Terraform-Vpc"
    env  = "Dev"
  }
}

# Internet Gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc1.id

  tags = {
    Name = "Terraform-IGW"
  }
}

# Subnet creation

resource "aws_subnet" "public1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.1.0/24" // class C 254 ips
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-public-sub1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.2.0/24" // class C 254 ips
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-public-sub2"
  }
}

# Private Subnet creation

resource "aws_subnet" "private1" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.3.0/24" // class C 254 ips
  availability_zone = "us-east-1a"

  tags = {
    Name = "Terraform-private-sub1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.vpc1.id
  cidr_block = "10.0.4.0/24" // class C 254 ips
  availability_zone = "us-east-1b"

  tags = {
    Name = "Terraform-private-sub2"
  }
}