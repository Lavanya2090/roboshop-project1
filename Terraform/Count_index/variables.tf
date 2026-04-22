variable "instance_type" {
  type        = list
  default     = ["mongodb", "catalog", "frontend", "redis", "shipping", "payment", "user", "mysql", "rabbitmq", "cart"]
}

/* variable "zone_id" {
    default = ""
}

variable "domain_name" {
    default = ""
} */

variable "fruits" {
    type = list(string)
    default = ["apple", "banana", "orange"]
}

variable "fruits_set" {
    type = set(string)
    default = ["apple", "banana", "orange"] #set will remove duplicates unlike list
}