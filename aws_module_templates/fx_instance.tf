resource "aws_instance" "fx_backend_tf" {
  ami = var.ami_id
  instance_type = var.instance_type
  count = var.instance_count
#   key_name = aws_key_pair.ssh-key.key_name
#   subnet_id = aws_subnet.public_subnet.id
#   vpc_security_group_ids = [ aws_security_group.fx_backend_sg.id ]
  tags = {
    Name = "${var.my_env}-fx"
    Environment = "${var.my_env}"
  }
}