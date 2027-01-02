output "recurso_id" {
  description = "Identificador do recurso terraform_data"
  value       = terraform_data.painel_status_config.id
}

output "resumo_config" {
  description = "Resumo declarativo aplicado"
  value       = terraform_data.painel_status_config.output
}