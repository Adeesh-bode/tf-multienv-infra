output "fx_vpc_id" {
  value = aws_vpc.tf-vpc.id
}

output "fx_public_subnet_id"{
    value = aws_subnet.public_subnet.id
}

output "ec2_ip" {
  value = aws_instance.fx_backend_tf.public_ip
}
