provider "aws" {
    region = "us-east-1"
}

resource "aws_s3_bucket" "fx-bucket" {
    bucket = "fx-bucket-new" // forces new resource name
#   region = "us-east-2" // forces other than providers blocks default region
    tags = {
        Name = "fx"
    }
}