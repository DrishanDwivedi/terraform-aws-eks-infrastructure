module "eks" {
  #Import the EKS module from the Terraform Registry
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"
  kubernetes_version = "1.33"

  name                   = local.name
  endpoint_public_access = true
  endpoint_private_access = true

  vpc_id                   = module.vpc.vpc_id
  subnet_ids               = module.vpc.private_subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  #Control Plane network
  addons = {
    vpc-cni = {
      most_recent = true
    }

    kube-proxy = {
      most_recent = true
    }

    coredns = {
      most_recent = true
    }
  }

  #Managing nodes in the cluster
  eks_managed_node_groups = {
    tws-cluster-ng = {
      instance_types = ["t3.medium"]

      attach_cluster_primary_security_group = true

      min_size     = 1
      desired_size = 1
      max_size     = 2

      capacity_type = "ON_DEMAND"
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}