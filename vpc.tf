resource "aws_vpc" "tf-vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "fx"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.tf-vpc.id
  cidr_block = "10.0.1.0/24" // means 10.0.1.<0-255> ips -- 5 default used by network
  availability_zone = "us-east-1a"
  map_public_ip_on_launch = true // default is false
}

resource "aws_internet_gateway" "tf-igw" {
  vpc_id = aws_vpc.tf-vpc.id
  tags = {
    Name = "fx"
  }
}


resource "aws_route_table" "tf-rt" {
  vpc_id = aws_vpc.example.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.example.id
  }

  tags = {
    Name = "fx"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.tf-rt.id
}


##### output

output "vpc_id" {
    value = aws_vpc.tf-vpc.id
}
output "subnet_id" {
    value = aws_subnet.public_subnet.id
}

