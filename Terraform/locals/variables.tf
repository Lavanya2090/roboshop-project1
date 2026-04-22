variable "name" {
    type = string
    default = "locals"
}

variable "environment" {
    type = string
    default = "dev"
}

/* variable "instance_name" {
    type = string
    default = "${var.name}-${var.environment}" #using interpolation to create a unique name for the
    # instance based on the name and environment variables like locals.dev
} */


variable ec2_tags {
    default = {
        name = "funlocals-demo"
        environment = "prod"
    }
}   

variable "sg_tags" {
    default = {
        name = "locals-demo"
    }
}