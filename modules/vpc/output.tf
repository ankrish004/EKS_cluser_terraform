output "aws_vpc" {
    value = aws_vpc.vpcmain
  
}

output "cluster_name" {
    value = var.eksclustername
  
}

output "vpc_id" {
  value = aws_vpc.vpcmain.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}