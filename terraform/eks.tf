module "eks" {
  source  = "terraform-aws-modules/eks/aws"    #specifies where the module code is / from where it is coming from
  version = "19.15.1"                          #which is the locked module version which ensures consistent behavior of eks module

  cluster_name                   = local.name  #set the cluster name that is EKS-cluster
  cluster_version                = "1.32"      #it will specify the k8s version
  cluster_endpoint_public_access = true        #make the EKS API endpoint publicly accessible

  cluster_addons = {                           #install core kubernetes addons
    coredns    = { most_recent = true }        #internal DNS will be handled by this addon
    kube-proxy = { most_recent = true }        #it will manage networking rules for pod-to-pod and pod-to-service communication
    vpc-cni    = { most_recent = true }        #enables k8s pods to use native AWS VPC networking
  }

  vpc_id                   = module.vpc.vpc_id           #uses the VPC ID that we define in vpc.tf in vpc module
  subnet_ids               = module.vpc.private_subnets  #uses the VPC private_subnets that we define in vpc.tf in vpc module
  control_plane_subnet_ids = module.vpc.intra_subnets    #uses the VPC intra_subnets that we define in vpc.tf in vpc module

  eks_managed_node_group_defaults = {          #these are default configurations for your managed node groups
    ami_type       = "AL2_x86_64"              #AL2_x86_64 is basically the 64bit x86 architecture
    instance_types = ["m7i-flex.large"]             #launch worker nodes of type ec2 and instance type is t2.medium
    attach_cluster_primary_security_group = true   #cluster main security groups will be attached to worker nodes for connectivity
  }

  eks_managed_node_groups = {                  #it defines a managed node group called cluster-wg
    cluster-wg = {
      min_size       = 1                       #minimum number of nodes in the group
      max_size       = 2                       #maximum number of nodes in the group
      desired_size   = 1                       #start with 1 node
      instance_types = ["m7i-flex.large"]           #ec2 type of instance for nodes
      capacity_type  = "SPOT"                  #use spot instances, the cheapest instances
      tags           = { ExtraTag = "helloworld" }   #custom tags applied to these ec2 instances
    }
  }

  # Tags
  tags = local.tags
}
