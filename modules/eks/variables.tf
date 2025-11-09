variable "cluster_name" {}
variable "cluster_version" {
  default = "1.30"
}
variable "vpc_id" {}
variable "subnet_ids" {
  type = list(string)
}

variable "eks_managed_node_groups" {
  type = map(any)
  default = {
    default = {
      desired_size   = 2
      min_size       = 1
      max_size       = 3
      instance_types = ["t3.medium"]
    }
  }
}
