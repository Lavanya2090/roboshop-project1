# terraform aws instance

this module cretaes aws instance in aws

## inputs
* project - (required) string type ,user must provide project name like roboshop, cataloge and etc
* environment - (required) string type, user must provide environment like prod, uat, dev and etc
* ami_id - (required) string type, user must provide ami_id of instance
* instance_type -(optional) string type, deafult value is t3.micro and user can override.
* sg_ids - (required)list(string), user must provide list of security group ids instance should have.
* tags -(optional)list type, users can provide the tags thay want to have

## outputs

*instance_id - ID of the instance created

*public_ip - public ip of the instance created

*private_ip - private ip of the instance created

