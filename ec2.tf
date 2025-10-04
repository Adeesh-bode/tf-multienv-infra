# to create ec2 we atleast need vpc, sg and keypair

resource "aws_key_pair" "ssh-key" {
  key_name = "fx-backend-key"
  public_key = file("E:/Devops/Terraform/tf-multienv-infra/tf-key.pub")
}

resource "aws_instance" "example" {
#   ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"
  key_name = aws_key_pair.ssh-key.key_name


  tags = {
    Name = "fx"
  }
}