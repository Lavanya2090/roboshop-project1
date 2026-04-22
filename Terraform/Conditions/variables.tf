variable "environment" {

  default     = "dev"
}

variable "ami_id" {
  type        = string
  default = "ami-0f3caa1cf4417e51b"
  description = "RHEL 9 image"
}


variable "instantce_type" {
  type        = string
  default     = "t3.micro"
}

variable "ec2_tags" {
  type = map
  default = {
    Name = "var_demo"
    project = "Roboshop"
    terraform = "true"
    environment = "dev"
  }
}

variable "sg_name" {
  type        = string
  default     = "allow_all _Terraform_vars"
}

variable "sg_description" {
  type        = string
  default     = "Allow TLS inbound traffic and all outbound traffic"
}

variable "sg_from_port" {
    type = number
    default = 0
}

variable "sg_to_port" {
    type = number
    default = 0
}

variable "cidr_blocks" {
    type = list
    default = ["0.0.0.0/0"]
}

variable "sg_tags" {
    type = map
    default = {
        Name = "allow_all _Terraform"
        project = "Roboshop"
        terraform = "true"
        environment = "dev"
    }
}
