# apenas para debugar o output do terraform
# output "eks_vpc_config" {
#   value = module.eks_cluster.eks_vpc_config
# }

output "cluster_oidc_issuer" {
  value = aws_eks_cluster.eks_cluster.identity
}