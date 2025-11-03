#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ VALIDAÇÃO PÓS-RESTAURAÇÃO                             ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

ERRORS=0
WARNINGS=0

echo -e "${BLUE}🔍 Verificando instalação...${NC}"
echo ""

# 1. Verificar package.json
if [ -f "package.json" ]; then
  echo -e "${GREEN}✅ package.json encontrado${NC}"
else
  echo -e "${RED}❌ package.json NÃO encontrado${NC}"
  ERRORS=$((ERRORS + 1))
fi

# 2. Verificar node_modules
if [ -d "node_modules" ]; then
  MODULE_COUNT=$(find node_modules -maxdepth 1 -type d 2>/dev/null | wc -l)
  if [ $MODULE_COUNT -gt 100 ]; then
    echo -e "${GREEN}✅ node_modules instalado ($MODULE_COUNT módulos)${NC}"
  else
    echo -e "${YELLOW}⚠️  node_modules existe mas parece incompleto${NC}"
    echo -e "   Execute: npm install"
    WARNINGS=$((WARNINGS + 1))
  fi
else
  echo -e "${RED}❌ node_modules NÃO encontrado${NC}"
  echo -e "   Execute: npm install"
  ERRORS=$((ERRORS + 1))
fi

# 3. Verificar binários importantes
echo ""
echo -e "${BLUE}🔍 Verificando binários...${NC}"

check_binary() {
  if [ -f "node_modules/.bin/$1" ]; then
    echo -e "${GREEN}✅ $1 disponível${NC}"
  else
    echo -e "${RED}❌ $1 NÃO encontrado${NC}"
    ERRORS=$((ERRORS + 1))
  fi
}

check_binary "vite"
check_binary "drizzle-kit"
check_binary "tsx"
check_binary "tsc"

# 4. Verificar arquivos de configuração
echo ""
echo -e "${BLUE}🔍 Verificando configurações...${NC}"

check_config() {
  if [ -f "$1" ]; then
    echo -e "${GREEN}✅ $1 encontrado${NC}"
  else
    echo -e "${RED}❌ $1 NÃO encontrado${NC}"
    ERRORS=$((ERRORS + 1))
  fi
}

check_config "vite.config.ts"
check_config "drizzle.config.ts"
check_config "tsconfig.json"
check_config "start.sh"

# 5. Verificar diretórios de código fonte
echo ""
echo -e "${BLUE}🔍 Verificando código fonte...${NC}"

check_dir() {
  if [ -d "$1" ]; then
    FILE_COUNT=$(find "$1" -type f 2>/dev/null | wc -l)
    echo -e "${GREEN}✅ $1/ encontrado ($FILE_COUNT arquivos)${NC}"
  else
    echo -e "${RED}❌ $1/ NÃO encontrado${NC}"
    ERRORS=$((ERRORS + 1))
  fi
}

check_dir "src"
check_dir "server"
check_dir "shared"

# 6. Verificar variáveis de ambiente
echo ""
echo -e "${BLUE}🔍 Verificando variáveis de ambiente...${NC}"

check_env() {
  if [ -n "${!1}" ]; then
    echo -e "${GREEN}✅ $1 configurado${NC}"
  else
    if [ "$2" == "required" ]; then
      echo -e "${RED}❌ $1 NÃO configurado (obrigatório)${NC}"
      ERRORS=$((ERRORS + 1))
    else
      echo -e "${YELLOW}⚠️  $1 não configurado (opcional)${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi
}

check_env "DATABASE_URL" "required"
check_env "JWT_SECRET" "optional"
check_env "SESSION_SECRET" "optional"

# 7. Testar conexão com banco (se disponível)
if [ -n "$DATABASE_URL" ]; then
  echo ""
  echo -e "${BLUE}🔍 Testando conexão com banco...${NC}"
  
  # Tentar push do schema (modo dry-run)
  if timeout 30s npm run db:push -- --dry-run 2>&1 | grep -q "No schema changes"; then
    echo -e "${GREEN}✅ Conexão com banco OK${NC}"
  else
    echo -e "${YELLOW}⚠️  Verifique a conexão com o banco${NC}"
    echo -e "   Execute: npm run db:push"
    WARNINGS=$((WARNINGS + 1))
  fi
fi

# 8. Verificar .gitignore
echo ""
echo -e "${BLUE}🔍 Verificando .gitignore...${NC}"

if [ -f ".gitignore" ]; then
  IGNORE_ERRORS=0
  
  grep -q "node_modules" .gitignore || { echo -e "${RED}   ❌ Faltando: node_modules${NC}"; IGNORE_ERRORS=$((IGNORE_ERRORS + 1)); }
  grep -q "dist" .gitignore || { echo -e "${YELLOW}   ⚠️  Faltando: dist${NC}"; IGNORE_ERRORS=$((IGNORE_ERRORS + 1)); }
  grep -q ".cache" .gitignore || { echo -e "${YELLOW}   ⚠️  Faltando: .cache${NC}"; IGNORE_ERRORS=$((IGNORE_ERRORS + 1)); }
  
  if [ $IGNORE_ERRORS -eq 0 ]; then
    echo -e "${GREEN}✅ .gitignore completo${NC}"
  else
    echo -e "${YELLOW}⚠️  .gitignore incompleto ($IGNORE_ERRORS itens faltando)${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
else
  echo -e "${RED}❌ .gitignore NÃO encontrado${NC}"
  ERRORS=$((ERRORS + 1))
fi

# Resumo final
echo ""
echo "╔════════════════════════════════════════════════════════════╗"
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
  echo "║  ✅ VALIDAÇÃO PASSOU - TUDO OK!                           ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo -e "${GREEN}🎉 Projeto restaurado com sucesso!${NC}"
  echo ""
  echo "📝 Próximos passos:"
  echo "   1. Inicie o servidor: npm run dev"
  echo "   2. Acesse: http://localhost:5000"
  echo "   3. Login: daviemericko@gmail.com / 123456"
  EXIT_CODE=0
elif [ $ERRORS -eq 0 ]; then
  echo "║  ⚠️  VALIDAÇÃO PASSOU COM AVISOS                          ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo -e "${YELLOW}⚠️  Encontrados $WARNINGS avisos${NC}"
  echo "   O projeto deve funcionar, mas verifique os avisos acima"
  EXIT_CODE=0
else
  echo "║  ❌ VALIDAÇÃO FALHOU                                      ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  echo -e "${RED}❌ Encontrados $ERRORS erros e $WARNINGS avisos${NC}"
  echo ""
  echo "🔧 Correções necessárias:"
  if [ ! -d "node_modules" ]; then
    echo -e "   ${YELLOW}• npm install${NC}"
  fi
  if [ -z "$DATABASE_URL" ]; then
    echo -e "   ${YELLOW}• Configure DATABASE_URL no Replit Secrets${NC}"
  fi
  EXIT_CODE=1
fi

echo ""
exit $EXIT_CODE
