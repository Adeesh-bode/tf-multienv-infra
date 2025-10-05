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
    protocol = "tcp"  // Choose based on the application's need of protocol:
    // - TCP: Reliable, connection-based (HTTP, HTTPS, SSH, SMTP, etc.)
    // - UDP: Faster, connectionless (DNS, DHCP, streaming, etc.)
    // - ICMP: Used for network diagnostics (ping, traceroute)
    cidr_blocks = ["0.0.0.0/0"] // any ipv4
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


resource "aws_instance" "fx_backend_tf" {
  ami           = var.ec2_ami
  instance_type = "t2.micro"
  key_name = aws_key_pair.ssh-key.key_name
  subnet_id = aws_subnet.public_subnet.id
  vpc_security_group_ids = [ aws_security_group.fx_backend_sg.id ]
  tags = {
    Name = "fx"
  }
}