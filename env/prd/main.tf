data "aws_secretsmanager_secret_version" "network" {
  secret_id = "vpcIDAndSubnetID-prod"
}

locals {
  network = jsondecode(data.aws_secretsmanager_secret_version.network.secret_string)
}

module "eks_prod" {
  source       = "../../modules/eks"
  cluster_name = "eks-prod"
  vpc_id       = local.network.vpc_id
  subnet_ids   = local.network.subnet_ids
}
