resource "aws_instance" "example" {

    for_each = var.instances #it is checking for instances variable and it will go down to variable
  # file and check for instances variable and come back here and create 4 ec2 instance with the name 
  #of key in the map and instance type as value in the map.

  ami           = "ami-0f3caa1cf4417e51b"
  instance_type = each.value



  vpc_security_group_ids = [aws_security_group.allow_tls.id]  #it is checing for security id so 
  #it will go down execty security id resource and come pback her keep sg id in vpc variable.

  tags = {
    Name = each.key
    project = "Roboshop"
  }
}

resource "aws_security_group" "allow_tls" {
  name        = "allow_all _Terraform"
  description = "Allow TLS inbound traffic and all outbound traffic"
  
    egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

    ingress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_all _Terraform"
  }
}