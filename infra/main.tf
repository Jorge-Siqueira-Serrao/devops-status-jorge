terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "painel_status_config" {
  input = {
    projeto  = var.projeto
    ambiente = var.ambiente
    servicos = var.servicos_monitorados
  }
}