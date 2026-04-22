locals {

    instance_name = "${var.name}-${var.environment}" #using interpolation to create a unique name for 
    # instance based on the name and environment variables like locals.dev
    instance_type = "t3.micro"
    common_tags = {
        project = "Roboshop"
        terraform = "true"
        environment = var.environment
    }
    ec2_final_tags = merge(loacala.common_tags, var.ec2_tags) #merging common tags with ec2 specific tags
}

