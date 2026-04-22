resource "aws_instance" "example" {
  count = 10 #will cretae 10 instances 
  ami           = "ami-0f3caa1cf4417e51b"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.allow_tls.id]  #it is checing for security id so 
  #it will go down execty security id resource and come pback her keep sg id in vpc variable.

  tags = {
    Name = var.instance_type[count.index]  #becoz of this count.index it will create 10 instances with name as
    # mongodb, catalog, frontend, redis, shipping, payment, user, mysql, rabbitmq, cart
    project = "Roboshop"
  }
}

resource "aws_security_group" "allow_tls" {
  name        = "allow_all _Terraform_roboshop"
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