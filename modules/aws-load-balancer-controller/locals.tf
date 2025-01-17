locals {
  oidc = split("/", var.oidc)[4] //captura somente o OIDC da url
}