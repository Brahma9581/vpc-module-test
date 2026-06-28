terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "brahma_remote_state"
    key = "expense_vpc"
    region = "us-east-1"
    dynamodb_table = "brahma-locking"
  }
}

provider "aws" {
    region = "us-east-1"
}

