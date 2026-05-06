variable "cidr_block" {
  type = string
}

variable "eksclustername" {
  type = string
}



variable "public_subnets" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}

variable "availability_zone" {
  type = list(string)
}