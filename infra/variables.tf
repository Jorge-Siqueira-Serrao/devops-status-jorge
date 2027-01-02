variable "projeto" {
  type        = string
  description = "Nome do projeto monitorado"
  default     = "devops-status-jorge"
}

variable "ambiente" {
  type        = string
  description = "Ambiente lógico do laboratório local"
  default     = "lab-local"
}

variable "servicos_monitorados" {
  type        = list(string)
  description = "Lista de serviços fictícios do painel"
  default     = ["portal", "api", "relatorios"]
}