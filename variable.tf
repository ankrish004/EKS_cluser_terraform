variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "clustername" {
    type = string
    default = "eks-demo"
}




variable "cluster_version" {
    type = string
    default = "1.31"
  
}

variable "node_group" {
    type = map(object({
        
        instance_type = list(string)

        capacity_type = string

        scaling_config = object({
        desired_capacity = number
        max_capacity = number
        min_capacity = number
    })

    }))

    default = {main = {
    instance_type = ["t3.small"]

    capacity_type = "SPOT"

    scaling_config = {
      desired_capacity = 1
      max_capacity     = 1
      min_capacity     = 1
    }
  }
 
  
 }
}


variable "public_subnets" {
  type = list(string)
    default = [ "10.0.1.0/24", "10.0.2.0/24" ]
}

variable "private_subnets" {
  type = list(string)
  default = [ "10.0.11.0/24", "10.0.12.0/24" ]
}

variable "availability_zone" {
    type = list(string)
      
    default = ["us-east-1a", "us-east-1b"]
}