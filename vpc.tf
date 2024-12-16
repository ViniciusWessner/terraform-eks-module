#Criando a VPC
resource "aws_vpc" "eks_vpc" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = merge( #faz o merge das tags centalizadas + tag name
    local.tags,
    {
      Name = "${var.project_name}-vpc"
    }
  )
}
