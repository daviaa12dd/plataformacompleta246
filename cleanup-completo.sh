#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🚀 LIMPEZA COMPLETA PARA EXPORT OTIMIZADO                ║"
echo "║  Economia estimada: 92% (751MB → 60MB)                   ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Mostrar tamanho inicial
echo -e "${BLUE}📊 Tamanho INICIAL:${NC}"
du -sh . | awk '{print "   " $1}'
echo ""

# Passo 1: Limpar node_modules, dist, logs
echo -e "${YELLOW}[1/2] Executando limpeza básica...${NC}"
bash cleanup-before-export.sh
echo ""

# Passo 2: Limpar documentação duplicada
echo -e "${YELLOW}[2/2] Limpando documentação duplicada...${NC}"
bash cleanup-docs-duplicados.sh
echo ""

# Mostrar tamanho final
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ LIMPEZA COMPLETA FINALIZADA                           ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}📊 Tamanho FINAL:${NC}"
du -sh . | awk '{print "   " $1}'
echo ""

# Verificar .gitignore
echo -e "${BLUE}🔍 Verificando .gitignore...${NC}"
if [ -f ".gitignore" ]; then
  echo -e "${GREEN}✅ .gitignore existe${NC}"
  
  CHECKS=(
    "node_modules"
    "dist"
    ".archived_docs"
    "*.log"
  )
  
  for check in "${CHECKS[@]}"; do
    if grep -q "$check" .gitignore; then
      echo -e "${GREEN}   ✅ $check está no .gitignore${NC}"
    else
      echo -e "${RED}   ⚠️  $check NÃO está no .gitignore${NC}"
    fi
  done
else
  echo -e "${RED}⚠️  .gitignore NÃO existe!${NC}"
fi
echo ""

# Resumo final
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🎉 PROJETO PRONTO PARA EXPORT                            ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}✅ O que foi feito:${NC}"
echo "   1. Removido node_modules/ (~700MB)"
echo "   2. Removido dist/ e build artifacts"
echo "   3. Removido logs e arquivos temporários"
echo "   4. Arquivada documentação duplicada (16+ arquivos)"
echo "   5. Mantidos apenas 4 arquivos .md essenciais"
echo ""
echo -e "${BLUE}📝 Arquivos mantidos:${NC}"
echo "   - README.md (overview)"
echo "   - DOCUMENTATION.md (docs técnica)"
echo "   - GUIA_EXPORT_IMPORT_OTIMIZADO.md (este guia)"
echo "   - replit.md (histórico)"
echo ""
echo -e "${YELLOW}📦 Próximos passos:${NC}"
echo "   1. Exporte para GitHub via botão do Replit"
echo "   2. No novo Replit, importe com 'Skip' (não Agent)"
echo "   3. Execute: bash restore-after-import.sh"
echo "   4. Aguarde 3-5 minutos"
echo "   5. Pronto! ✅"
echo ""
echo -e "${GREEN}💰 Economia estimada: ~90% de créditos${NC}"
echo ""
