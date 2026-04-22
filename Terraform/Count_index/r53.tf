/* resource "aws_route53_record" "www" {
  count = 10
  zone_id = var.zone_id
  name    = "${var.instance_type[count.index]}.${var.domain_name}" #mongodb.domain_name
  type    = "A"
  ttl     = 300
  #records = [aws_instance.example[count.index].privateip]
} */