# terraform-eks

Entanda melhor a arquitetura do projeto que estou criando, a ideia inicial eh realizar a criacao de toda uma infraestrutura diretamente no terraform

<img src="https://raw.githubusercontent.com/ViniciusWessner/terraform-eks/refs/heads/main/assets/arquitetura_do_projeto.png?token=GHSAT0AAAAAACYYZL6EGWAP4IN6COMXLBMYZ3BML3Q" alt="Arquitetura do projeto"">

Para facilitar, podemos criar alguns hooks utilizando o pre-commit que podera nos ajudar em relacao a isso, achei muito interessante utilizar para deixar o codigo mais bonitinho e bem identado, trouxe abaixo a configuracao que estou usando neste projeto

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