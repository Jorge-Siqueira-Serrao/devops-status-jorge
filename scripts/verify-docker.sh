#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. Sistema e Versao do Docker ==="
uname -a || true
docker --version

echo "=== 2. Status do Daemon Docker ==="
docker info --format '{{.ServerVersion}} - Containers: {{.ContainersRunning}} em execucao'

echo "=== 3. Imagens Locais ==="
docker images

echo "=== 4. Teste de Execucao de Container ==="
docker run --rm hello-world | head -n 6