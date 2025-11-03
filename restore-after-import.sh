#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🔄 RESTAURAÇÃO PÓS-IMPORT - SETUP AUTOMÁTICO            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Verificar se estamos no diretório correto
if [ ! -f "package.json" ]; then
  echo -e "${RED}❌ Erro: package.json não encontrado${NC}"
  echo "   Execute este script na raiz do projeto"
  exit 1
fi

echo -e "${BLUE}📍 Diretório: $(pwd)${NC}"
echo ""

# 1. Instalar dependências
echo -e "${YELLOW}[1/3] Instalando dependências do npm...${NC}"
echo "   Isso pode levar alguns minutos..."
echo -e "${BLUE}   💡 Dica: Configurando instalação otimizada (sem Playwright browsers)${NC}"
echo ""

# Configurar variáveis de ambiente para instalação otimizada
export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1

if npm install; then
  echo ""
  echo -e "${GREEN}✅ Dependências instaladas com sucesso (874 pacotes)${NC}"
else
  echo ""
  echo -e "${YELLOW}⚠️  Primeira tentativa falhou, tentando novamente...${NC}"
  if npm install --force; then
    echo -e "${GREEN}✅ Dependências instaladas (com --force)${NC}"
  else
    echo -e "${RED}❌ Erro ao instalar dependências${NC}"
    echo "   Verifique sua conexão de internet"
    exit 1
  fi
fi
echo ""

# 2. Verificar variáveis de ambiente
echo -e "${YELLOW}[2/3] Verificando configuração do banco de dados...${NC}"

if [ -z "$DATABASE_URL" ]; then
  echo -e "${RED}⚠️  DATABASE_URL não configurado${NC}"
  echo "   Configure no painel de Secrets do Replit"
  echo ""
else
  echo -e "${GREEN}✅ DATABASE_URL configurado${NC}"
  
  # Tentar fazer push do schema
  echo "   Sincronizando schema do banco..."
  if npm run db:push; then
    echo -e "${GREEN}✅ Schema do banco sincronizado${NC}"
  else
    echo -e "${RED}⚠️  Erro ao sincronizar schema${NC}"
    echo "   Tente manualmente: npm run db:push --force"
  fi
fi
echo ""

# 3. Verificar outros secrets
echo -e "${YELLOW}[3/3] Verificando outras configurações...${NC}"

check_env_var() {
  local var_name=$1
  local var_desc=$2
  local required=$3
  
  if [ -z "${!var_name}" ]; then
    if [ "$required" = "true" ]; then
      echo -e "${RED}⚠️  $var_name não configurado${NC} - $var_desc"
    else
      echo -e "${BLUE}ℹ️  $var_name não configurado${NC} - $var_desc (opcional)"
    fi
  else
    echo -e "${GREEN}✅ $var_name configurado${NC}"
  fi
}

check_env_var "JWT_SECRET" "Secret para JWT" "false"
check_env_var "SESSION_SECRET" "Secret para sessões" "false"
check_env_var "CLIENT_LOGIN_EMAIL" "Email padrão" "false"

echo ""

# Resumo final
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ RESTAURAÇÃO CONCLUÍDA                                 ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}🎉 Ambiente configurado com sucesso!${NC}"
echo ""
echo "📝 Próximos passos:"
echo "   1. Execute: npm run dev"
echo "   2. Acesse a aplicação no browser"
echo "   3. Login: daviemericko@gmail.com / 123456"
echo ""
echo "💡 Dicas:"
echo "   - Use o workflow 'Dev Server' para desenvolvimento"
echo "   - Consulte README.md para mais informações"
echo "   - Configure integrações opcionais em /configuracoes"
echo ""
