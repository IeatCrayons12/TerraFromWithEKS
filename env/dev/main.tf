# data "aws_secretsmanager_secret_version" "network" {
#   secret_id = "vpcIDAndSubnetID"
# }

# locals {
#   network = jsondecode(data.aws_secretsmanager_secret_version.network.secret_string)
# }

# module "eks_dev" {
#   source       = "../../modules/eks"
#   cluster_name = "eks-dev"
#   vpc_id       = local.network.vpc_id
#   subnet_ids   = local.network.subnet_ids

#   # optional: smaller nodes for dev
#   eks_managed_node_groups = {
#     default = {
#       desired_size   = 1
#       min_size       = 1
#       max_size       = 2
#       instance_types = ["t3.small"]
#     }
#   }
# }
module "eks" {
  source = "../../modules/eks"

  cluster_name    = "dev-eks-cluster"
  cluster_version = "1.30"
  vpc_id          = "vpc-0f405f5a7c03d39b1"
  subnet_ids      = ["subnet-098da2b1547225acf","subnet-091c746132c55fcea"]

  eks_managed_node_groups = {
    default = {
      desired_size   = 2
      min_size       = 1
      max_size       = 3
      instance_types = ["t3.medium"]
    }
  }
}
