locals {                                      #local block basically defines local variables which you can reuse throughout configuration files step by step
  region          = "ap-southeast-2"          #mention the region which you are going to use
  name            = "EKS-cluster"             #so basically it is the name of your eks cluster
  vpc_cidr        = "172.31.32.0/20"          #you have to copy your default_vpc cidr block here from your aws account
  azs             = ["ap-southeast-2a", "ap-southeast-2b"]     #provide availability zone and keep only 2
  public_subnets  = ["172.31.33.0/24", "172.31.34.0/24"]       #/24 means 256 IPs per subnet
  private_subnets = ["172.31.35.0/24", "172.31.36.0/24"]       #as these are private they are not accessible for internet access and usually for workers and databases
  intra_subnets   = ["172.31.37.0/24", "172.31.38.0/24"]       #are used for internal services like inter-node communication or load balancing

  tags = {
    Example = local.name          #the tag here is local.name basically helps in identification of AWS console resources
  }
}

terraform {
  required_version = ">= 1.3.0"               #ensures that terraform version 1.3.0 or higher will work and prevents using any outdated version that may not support

  required_providers {
    aws = {
      source  = "hashicorp/aws" # this means it is officially being provided by AWS from Hashicorp
      version = "4.67.0"  # exact version to avoid conflicts
    }
  }
}

provider "aws" {
  region = local.region #tells terraform which AWS region to use and pulls the value from your local variable i.e. region
}
