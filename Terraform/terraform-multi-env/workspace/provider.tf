terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.33.0"
    }
  }

#this bucket is already created and we are using it for remote state. we can use any bucket but make
# sure to give the correct name and path.
  backend "s3" {
    bucket = "aws-demo-s3-amazon-bucket1"
    key    = "remote-locals.tfsate" #this name can be anything but make sure to give the correct name and path.
    region = "us-east-1"
    encrypt = true
    use_lockfile = true #to avoid prallel access
  }
}


provider "aws" {
  region = "us-east-1"
}