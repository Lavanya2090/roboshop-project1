module "ec2" {
  source= "../terraform-aws-instance"
  project = roboshop
  environment = dev
  ami_id = ""
  sg_ids = [""]
  instance_type = "t3.large"
  tags = {
    name = roboshop-dev-catalogue"
  }
}
