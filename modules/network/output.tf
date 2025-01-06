output "subnet-pub-1a" {
  value = aws_subnet.eks_subnet_public_1a.id
}

output "subnet-pub-1b" {
  value = aws_subnet.eks_subnet_public_1b.id
}

output "subnet-priv-1a" {
  value = aws_subnet.eks_subnet_private_1a.id
}

output "subnet-priv-1b" {
  value = aws_subnet.eks_subnet_private_1b.id
}