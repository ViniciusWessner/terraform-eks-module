# terraform-eks

A proposta deste projeto é provisionar e gerenciar toda a infraestrutura necessária para executar um cluster Amazon EKS na AWS, utilizando o Terraform como ferramenta principal de Infrastructure as Code (IaC).

A ideia é manter todos os componentes da infraestrutura definidos em código, seguindo uma arquitetura modular que facilite a organização, manutenção e evolução do projeto.

## Arquitetura do Projeto
Abaixo, temos uma representação da arquitetura que estamos desenvolvendo, contemplando os principais componentes necessários para a criação e gerenciamento do ambiente EKS.

<img src="https://github.com/ViniciusWessner/terraform-eks/blob/main/assets/arquitetura_do_projeto.png?raw=true" alt="Menu" width="800">

## Padronização e validação do código

Para facilitar o desenvolvimento e manter uma padronização entre os arquivos Terraform, podemos utilizar alguns hooks com o pre-commit.

Essa ferramenta permite automatizar algumas verificações antes de cada commit, ajudando a manter o código organizado, bem formatado e com validações básicas.

Neste projeto, estou utilizando o repositório pre-commit-terraform, que disponibiliza diversos hooks específicos para trabalhar com Terraform.

A configuração utilizada inicialmente é a seguinte:


``` YAML
repos:
-   repo: https://github.com/antonbabenko/pre-commit-terraform
    rev: v1.96.2
    hooks:
    - id: terraform_fmt #formatar o codigo
      args:
        - --args=-recursive #processa subdiretorios
    - id: terraform_validate #valida a sintaxe e erros de escrita
```

## Como utilizar
Faca a importação do modulo, crie um arquivo local.tags na raiz do projeto com o seguinte conteudo
``` terraform
locals {
  tags = {
    Department   = "Devops" //your team
    Organization = "Infraestructure and Operations" //your org
    Project      = "EKS" //your project name
    Environment  = "Development" //your Env
  }
}
```




## Comandos uteis para a utilizacao deste projeto

``` bash
terraform init
```

``` bash
terraform validate
```

``` bash
terraform fmt
```

``` bash
terraform plan
```

``` bash
terraform apply -auto-aprove
```

``` bash
terraform destroy
```


<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | 5.80.0 |
| <a name="requirement_helm"></a> [helm](#requirement\_helm) | 3.0.0-pre1 |
| <a name="requirement_kubernetes"></a> [kubernetes](#requirement\_kubernetes) | 2.35.1 |

## Providers

No providers.

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_eks_aws_load_balancer_controller"></a> [eks\_aws\_load\_balancer\_controller](#module\_eks\_aws\_load\_balancer\_controller) | ./modules/aws-load-balancer-controller | n/a |
| <a name="module_eks_cluster"></a> [eks\_cluster](#module\_eks\_cluster) | ./modules/cluster | n/a |
| <a name="module_eks_managed_node_group"></a> [eks\_managed\_node\_group](#module\_eks\_managed\_node\_group) | ./modules/managed-node-group | n/a |
| <a name="module_eks_network"></a> [eks\_network](#module\_eks\_network) | ./modules/network | n/a |

## Resources

No resources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cidr_block"></a> [cidr\_block](#input\_cidr\_block) | networking CIDR block to be used for the VPC | `string` | n/a | yes |
| <a name="input_project_name"></a> [project\_name](#input\_project\_name) | Project name to be used to name the resources | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cluster_oidc_issuer"></a> [cluster\_oidc\_issuer](#output\_cluster\_oidc\_issuer) | n/a |
<!-- END_TF_DOCS -->
