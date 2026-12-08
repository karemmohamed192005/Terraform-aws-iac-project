# Network variables

variable "vpc_cidr" {
    description = " The ipv4 cidr_block for the vpc "
    type = string
    defult = "10.0.0.0/16"
}



variable "enable_dns_hostnames" {
    description = " should be true to enable dns hostname in the vpc "
    type = bool
    defult = true
}




variable "enable_dns_support" {
    description = " should be true to enable dns support in the vpc "
    type = bool
    defult = true
}



variable "public_subnet_cidrs" {
    description = " A list of cidr_block for public subnets "
    type = list(string)
    defult = ["10.0.1.0/24 , 10.0.2.0/24"]
}





variable "private_subnet_cidrs" {
    description = " A list of cidr_block for private subnets "
    type = list(string)
    defult = ["10.0.11.0/24 , 10.0.12.0/24"]
}




variable "environment" {
    description = " Environment name used in resourse names and tags  "
    type = string
    defult = "dev"
}





variable "tags" {
    description = " A map of tags to assign to all resources in this module. "
    type = map(string)
    defult = {}
}



