data "aws_secretsmanager_secret_version" "network" {
  secret_id = "vpcIDAndSubnetID"
}

locals {
  network = jsondecode(data.aws_secretsmanager_secret_version.network.secret_string)
}

module "eks_dev" {
  source       = "../../modules/eks"
  cluster_name = "eks-dev"
  vpc_id       = local.network.vpc_id
  subnet_ids   = local.network.subnet_ids
}
