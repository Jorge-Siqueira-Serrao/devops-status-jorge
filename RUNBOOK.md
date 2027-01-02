# RUNBOOK — Painel de Status (`devops-status-jorge`)

## 1. Sintomas comuns
- `Connection refused` na porta publicada localmente.
- `HTTP 404` em caminhos inexistentes ou mal digitados.
- Pipeline falhando no GitHub Actions (CI/CD).

## 2. Comandos de diagnóstico
```bash
# Status, logs e recursos do container local
docker ps -a --filter name=status-m8
docker logs status-m8
docker stats --no-stream status-m8

# Testes HTTP
curl -i http://localhost:8088/
curl -i http://localhost:8088/nao-existe