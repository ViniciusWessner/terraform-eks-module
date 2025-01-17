//faz a chamada para a AWS para pegar o ID da conta
data "aws_caller_identity" "current" {}

//faz a chamada para a AWS para pegar a regiao
data "aws_region" "current" {} 