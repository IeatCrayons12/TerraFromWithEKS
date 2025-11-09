module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.24"  # Use v20 instead of v19

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id                         = var.vpc_id
  subnet_ids                     = var.subnet_ids
  control_plane_subnet_ids       = var.subnet_ids
  
  cluster_endpoint_public_access = true

  eks_managed_node_groups = var.eks_managed_node_groups

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}