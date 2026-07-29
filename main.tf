terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-1"
}

resource "aws_vpc" "santiago" {
  cidr_block           = "10.7.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name  = "ilha-santiago"
    Grupo = "sotavento"
  }
}

resource "aws_subnet" "praia" {
  vpc_id            = aws_vpc.santiago.id
  cidr_block        = "10.7.1.0/24"
  availability_zone = "eu-west-1a"

  tags = {
    Name = "concelho-praia"
  }
}

resource "aws_internet_gateway" "santiago_igw" {
  vpc_id = aws_vpc.santiago.id

  tags = {
    Name = "igw-santiago"
  }
}