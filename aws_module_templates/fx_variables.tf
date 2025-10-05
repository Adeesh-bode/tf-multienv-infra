variable "my_env" {
  description = "Environments to deploy to"
  type = string
}

variable "ami_id" {
  description = "AMI ID to use for the instance"
  type = string
  default = "ami-084568db4383264d4"
}

variable "instance_type" {
  description = "Instance type to use for the instance"
  type = string
}


variable "instance_count" {
  description = "Number of instances to deploy"
  type = number
  default = 1
}
