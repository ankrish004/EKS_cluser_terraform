variable "clustername" {
    type = string
}

variable "subnet_ids" {
    type = list(string)
}

variable "vpc_id" {
    type = string
}

variable "cluster_version" {
    type = string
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
  
}


