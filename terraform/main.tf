terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.69.0"
    }
  }
}
provider "aws" {
  region = "us-east-1"
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  endpoints {
    ec2            = "http://localhost:4566"
    s3             = "http://localhost:4566"
    sqs            = "http://localhost:4566"
    sns            = "http://localhost:4566"
    dynamodb       = "http://localhost:4566"
    ssm            = "http://localhost:4566"
    secretsmanager = "http://localhost:4566"
  }
}

resource "aws_vpc" "development-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    name = "test"
  }
}

resource "aws_subnet" "dev-subnet-1n" {
  vpc_id = aws_vpc.development-vpc.id
  cidr_block = "10.0.10.0/24"
  availability_zone = "us-east-1a"
}

data "aws_vpc" "existing_vpc" {
  tags = {
    name = "test"
  }
}

resource "aws_subnet" "dev-subnet-2n" {
  vpc_id = data.aws_vpc.existing_vpc.id
  cidr_block = "10.0.20.0/24"
  availability_zone = "us-east-1b"
}