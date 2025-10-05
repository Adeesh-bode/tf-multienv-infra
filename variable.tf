variable "fx_dynamotable_name" {
  type = string
  default = "fx_database"
  description = "Name of the DynamoDB table"
}

variable "ec2_ami" {
  type = string
  default = "ami-084568db4383264d4"
}