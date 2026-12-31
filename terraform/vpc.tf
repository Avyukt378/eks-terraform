module "vpc" {                                  #it is a module which is also reusable which sets of a terraform resource or resources
  source  = "terraform-aws-modules/vpc/aws"     #we specify where the module code comes from
  version = "~> 4.0"                            #which version you are using and if you provide it, it keeps it stable while patch updates

  name = local.name              #here EKS-cluster will come from provider.tf file through locals
  cidr = local.vpc_cidr          #defines the VPC CIDR block ("172.31.32.0/20")

  azs             = local.azs                   #availability zones to spread the subnets
  private_subnets = local.private_subnets       #CIDR ranges for private subnets
  public_subnets  = local.public_subnets        #CIDR ranges for public subnets
  intra_subnets   = local.intra_subnets         #CIDR ranges for intra subnets

  enable_nat_gateway = true                     #Ensures NAT GATEWAY is created, also allows private subnets to access the internet

  public_subnet_tags = {                        #it applies tags to public subnets
    "kubernetes.io/role/elb" = 1                # tells the k8s that these subnets should be used for external loadbalancers (internet facing)
  }

  private_subnet_tags = {                       #it applies tags to private subnets
    "kubernetes.io/role/internal-elb" = 1
  }
}
