module "eks_network" {
  source       = "./modules/network"
  cidr_block   = var.cidr_block
  project_name = var.project_name
  tags         = local.tags
}

module "eks_cluster" {
  source           = "./modules/cluster"
  project_name     = var.project_name
  tags             = local.tags
  public_subnet_1a = module.eks_network.subnet-pub-1a
  public_subnet_1b = module.eks_network.subnet-pub-1b
}

// A utilizacao do modulo managed node grou ela possui dependencia dos modulos de cluster e network
module "eks_managed_node_group" {
  source            = "./modules/managed-node-group"
  project_name      = var.project_name
  tags              = local.tags
  cluster_name      = module.eks_cluster.cluster_name //dependencia modulo de cluster (pega output)
  subnet_private_1a = module.eks_network.subnet-priv-1a
  subnet_private_1b = module.eks_network.subnet-priv-1b
}

module "eks_aws_load_balancer_controller" {
  source       = "./modules/aws-load-balancer-controller"
  project_name = var.project_name
  oidc         = module.eks_cluster.oidc //dependencia modulo de cluster (pega output)
  tags         = local.tags
  cluster_name = module.eks_cluster.cluster_name //dependencia modulo de cluster (pega output)
}