/* output "roboshop_instances" {
  value = aws_instance.example
  description = "List of all the EC2 instances to see oin output window"
} */


output "fruits"{
    value = var.fruits
    description = "List of fruits to see oin output window"
}

output "fruits_set"{
    value = var.fruits_set
    description = "List of fruits to see oin output window"
}