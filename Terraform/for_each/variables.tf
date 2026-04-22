variable "instances" {
    type = map
    default = {
        monodb = "t3.micro"
        catalog = "t3.small"
        cart = "t3.micro"
        user = "t3.micro"
    }
}