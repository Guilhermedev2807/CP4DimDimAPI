# DimDim API - Checkpoint Containerization & Cloud

API desenvolvida em .NET 8 com PostgreSQL containerizado e deploy na Microsoft Azure via Azure CLI.

## 📁 Estrutura de Arquivos de Teste e Banco
- `script_ddl.sql`: Script DDL para criação da tabela no banco de dados.
- `jsons/`: Contém os payloads de exemplo para as chamadas HTTP (POST, GET, PUT, DELETE).
- `db/`: Arquivos de configuração e Dockerfile do PostgreSQL.

---

## 🚀 Como Rodar Localmente (Docker)

### 1. Criar a Rede Docker
```bash
docker network create dimdim-net

2. Subir o Banco de Dados PostgreSQL
Bash
docker build -t 566087-db:v1 ./db
docker run -d --name dimdim-db --network dimdim-net -p 5432:5432 566087-db:v1

3. Build e Execução da API (.NET 8)
Bash
docker build -t 566087-app:v1 .
docker run -d --name dimdim-app --network dimdim-net -p 8080:8080 566087-app:v1

☁️ Scripts Azure CLI (Deploy na Nuvem)
Bash
# 1. Login e Criar Grupo de Recursos
az login
az group create --name rg-checkpoint-containers --location eastus

# 2. Criar Container Registry (ACR)
az acr create --resource-group rg-checkpoint-containers --name acr566087 --sku Basic

# 3. Autenticar, Taggear e Fazer Push das Imagens
az acr login --name acr566087
docker tag 566087-app:v1 acr566087.azurecr.io/566087-app:v1
docker push acr566087.azurecr.io/566087-app:v1

# 4. Habilitar Acesso Admin no ACR
az acr update --name acr566087 --admin-enabled true

# 5. Criar Instância no ACI (Azure Container Instance)
az container create \
  --resource-group rg-checkpoint-containers \
  --name aci-566087-app \
  --image acr566087.azurecr.io/566087-app:v1 \
  --cpu 1 --memory 1.5 \
  --registry-username acr566087 \
  --registry-password $(az acr credential show --name acr566087 --query "passwords[0].value" -o tsv) \
  --dns-name-label dimdim-app-566087 \
  --ports 8080

---

### Próximos Passos
1. Salve este arquivo **`README.md`**.
2. Faça o `git push` no repositório do GitHub.
3. Grave o vídeo (mínimo 720p com voz) mostrando os recursos na Azure (ACR/ACI), executando as chamadas HTTP (POST/GET/PUT/DELETE) e fazendo o `SELECT` no banco[cite: 1].
4. Monte o PDF (`<nome_grupo>_container.pdf`) com a capa, link do GitHub e link do Vídeo para
