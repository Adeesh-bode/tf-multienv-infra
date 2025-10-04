# to create ec2 we atleast need vpc, sg and keypair

resource "aws_key_pair" "ssh-key" {
  key_name = "fx-backend-key"
  public_key = file("E:/Devops/Terraform/tf-multienv-infra/tf-key.pub")
}


resource "aws_security_group" "fx_backend_sg" {
  name = "fx_backend_sg"
  description = "Allow ssh & inbound traffic to port 80"
  vpc_id = aws_vpc.tf-vpc.id
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_instance" "example" {
  ami           = "ami-084568db4383264d4"
  instance_type = "t2.micro"
  key_name = aws_key_pair.ssh-key.key_name
  subnet_id = aws_subnet.public_subnet.id
  tags = {
    Name = "fx"
  }
}