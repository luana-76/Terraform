# Desafio de Infraestrutura Local — S3 com LocalStack Desktop e Terraform

Guia completo para executar na sua máquina (Windows), seguindo exatamente as
etapas do desafio.

## 1. Configurar o LocalStack Desktop

1. Acesse **localstack.cloud** → seção **Downloads**.
2. Baixe o **LocalStack Desktop** para Windows.
3. Execute o instalador e abra a aplicação.
4. Na interface do Desktop, **inicie a instância local**.
5. Confirme que o serviço **S3** está com status **Running** (porta `4566`).

## 2. Instalar e configurar o Terraform

### Opção recomendada — Winget
Abra o PowerShell/CMD e rode:
```powershell
winget install Hashicorp.Terraform
```

### Opção manual (se o comando não for reconhecido)
1. Baixe o executável em `developer.hashicorp.com/terraform/downloads`.
2. Extraia `terraform.exe` para uma pasta, ex: `C:\terraform`.
3. Menu Iniciar → busque **"Editar as variáveis de ambiente do sistema"**.
4. Clique em **Variáveis de Ambiente** → selecione **Path** → **Editar**.
5. Clique em **Novo** e adicione o caminho da pasta (ex: `C:\terraform`).
6. Abra um **novo terminal** e valide:
```powershell
terraform -version
```

## 3. Infraestrutura como código

O arquivo `main.tf` (nesta mesma pasta) já está pronto, exatamente com o
código do desafio: provider apontando pro LocalStack + 3 buckets S3
(`app-frontend-vendas`, `app-frontend-admin`, `app-frontend-cliente`) com
hospedagem de site estático configurada.

Copie a pasta `terraform-localstack-s3` inteira para sua máquina — ela já
contém o `main.tf` pronto para uso.

## 4. Executando o Deploy

Com o LocalStack Desktop rodando, abra o terminal **dentro da pasta onde está
o `main.tf`** e rode, em ordem:

```powershell
# Prepara o diretório e baixa o provider AWS
terraform init

# Mostra o que será criado (deve listar 6 recursos: 3 buckets + 3 configs de site)
terraform plan

# Aplica de fato, criando os recursos no LocalStack
terraform apply -auto-approve
```

**Validação final:** abra o LocalStack Desktop → **Resources > S3** → confirme
que os três buckets foram criados:
- `app-frontend-vendas`
- `app-frontend-admin`
- `app-frontend-cliente`

## 5. (Bônus) Subindo os front-ends de verdade

Seu `Desafio.zip` continha 3 pastas de front-end (Desafio 1, 2 e 3). Incluí o
script `deploy-frontends.sh` que já envia cada pasta para o bucket
correspondente via AWS CLI, usando o mesmo endpoint do LocalStack.

Mapeamento usado (ajuste no script se quiser trocar):
| Pasta        | Bucket                  |
|--------------|--------------------------|
| Desafio 1    | app-frontend-vendas      |
| Desafio 2    | app-frontend-admin       |
| Desafio 3    | app-frontend-cliente     |

Passos:
```bash
# na pasta que contém "Desafio 1", "Desafio 2", "Desafio 3" e o script
chmod +x deploy-frontends.sh
./deploy-frontends.sh
```

Isso deixa a infraestrutura **pronta para receber os arquivos do front-end**,
como pede a última linha do desafio.
