#!/bin/bash
# ==========================================================
# Deploy dos 3 front-ends (Desafio 1, 2, 3) para os buckets
# S3 criados pelo Terraform no LocalStack.
#
# Requer: AWS CLI instalado (aws --version)
# Requer: os buckets já criados via `terraform apply`
#
# Uso:
#   1. Coloque este script na mesma pasta onde estão as
#      pastas "Desafio 1", "Desafio 2" e "Desafio 3"
#   2. chmod +x deploy-frontends.sh
#   3. ./deploy-frontends.sh
# ==========================================================

set -e

ENDPOINT="http://s3.localhost.localstack.cloud:4566"
export AWS_ACCESS_KEY_ID="test"
export AWS_SECRET_ACCESS_KEY="test"
export AWS_DEFAULT_REGION="us-east-1"

# Ajuste este mapeamento se quiser trocar qual pasta vai para qual bucket
declare -A MAPA=(
  ["Desafio 1"]="app-frontend-vendas"
  ["Desafio 2"]="app-frontend-admin"
  ["Desafio 3"]="app-frontend-cliente"
)

for PASTA in "${!MAPA[@]}"; do
  BUCKET="${MAPA[$PASTA]}"
  echo ">> Enviando '$PASTA' para o bucket '$BUCKET'..."
  aws --endpoint-url="$ENDPOINT" s3 sync "./$PASTA" "s3://$BUCKET" --delete
  echo ">> Concluído: $BUCKET"
  echo "   URL do site: http://$BUCKET.s3-website.localhost.localstack.cloud:4566"
  echo
done

echo "Todos os front-ends foram enviados com sucesso!"
