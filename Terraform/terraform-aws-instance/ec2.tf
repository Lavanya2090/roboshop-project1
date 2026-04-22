resource "aws_instance" "this" {
  ami           = "ami-0f3caa1cf4417e51b"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.allow_tls.id]  #it is checing for security id so 
  #it will go down execty security id resource and come pback her keep sg id in vpc variable.

  tags = {
    Name = "Terraform"
    project = "Roboshop"
  }
}

