# Terraform Block
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Provider Block -- here confign aws as provider
# provider "aws" {
#   region = "us-east-1"
# }

# Resource Block
# resource "aws_vpc" "example" {
#   cidr_block = "10.0.0.0/16"
# }