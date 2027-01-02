# Painel de Status — DevOps

Aplicação estática de status de serviços fictícios, construída como laboratório prático de DevOps: conteinerização, orquestração local, CI/CD, infraestrutura como código e observabilidade.

🔗 **Demo ao vivo:** https://jorge-siqueira-serrao.github.io/devops-status-jorge/

## Sobre o projeto

O painel exibe o estado de serviços fictícios e calcula a porcentagem de serviços operacionais (`availability()`). O foco do projeto não é o frontend, e sim a infraestrutura e o fluxo de entrega em volta dele:

- **Docker** — imagem multi-stage: build com Node 22 (Alpine) e entrega com Nginx 1.27.4 (Alpine)
- **Docker Compose** — Nginx servindo o painel + Redis 7.4 com persistência (AOF), rede bridge própria e volumes nomeados para logs e dados
- **CI** — GitHub Actions em todo pull request para a `main`: `npm ci`, testes e build com Node 22
- **CD** — deploy automático no GitHub Pages a cada push na `main`
- **Terraform** — configuração declarativa do projeto em `infra/` (projeto, ambiente e serviços monitorados)
- **Runbook** — diagnóstico e recuperação documentados em [`RUNBOOK.md`](RUNBOOK.md)
- **Evidências** — registro de cada marco do laboratório em [`evidencias/`](evidencias/) (M2 a M8)

## Como rodar

### Local (Node >= 20, recomendado 22)

```bash
npm ci
npm test
npm run build
npm run dev
# http://localhost:5173
```

### Docker

```bash
docker build -t devops-status-jorge .
docker run --rm -p 8080:80 devops-status-jorge
# http://localhost:8080
```

### Docker Compose (painel + Redis)

```bash
docker compose up -d
# http://localhost:8080
docker compose down
```

Para verificar o ambiente Docker local: `./scripts/verify-docker.sh`

## Estrutura

```
src/          HTML, CSS e JS do painel
test/         testes (node --test)
scripts/      build, servidor de desenvolvimento e verificação do Docker
infra/        Terraform (main.tf, variables.tf, outputs.tf)
evidencias/   evidências dos marcos M2–M8
.github/      workflows de CI (ci.yml) e CD (deploy.yml)
Dockerfile    imagem multi-stage Node 22 → Nginx
compose.yaml  Nginx + Redis, rede e volumes
RUNBOOK.md    sintomas, diagnóstico e recuperação
```

O build gera `dist/` (não versionado). O app usa caminhos relativos para funcionar no GitHub Pages de projeto.

## CI/CD

| Workflow | Gatilho | O que faz |
|---|---|---|
| `ci.yml` | pull request para `main` | instala dependências, roda testes e build |
| `deploy.yml` | push na `main` | testes, build e publicação no GitHub Pages |

## Autor

Jorge Siqueira Serrão — [GitHub](https://github.com/Jorge-Siqueira-Serrao)
