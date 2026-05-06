terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
  }


    backend "s3" {
    bucket = "eks-terraform-state-bucket001"
    key    = "terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    dynamodb_table = "terraform-lock"
    }

}


provider "aws" {
    region = "us-east-1"
  
}

module "vpc" {
  source = "./modules/vpc"

  cidr_block        = var.vpc_cidr
  availability_zone = var.availability_zone
  public_subnets    = var.public_subnets
  private_subnets   = var.private_subnets
  eksclustername    = var.clustername
}


module "eks" {
    source = "./modules/eks"
  
  clustername       = var.clustername
  vpc_id             = module.vpc.vpc_id
  cluster_version   = var.cluster_version
  subnet_ids       =  module.vpc.private_subnet_ids
  node_group       = var.node_group
}