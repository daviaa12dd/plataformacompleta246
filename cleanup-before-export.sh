#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🧹 LIMPEZA PRÉ-EXPORT - ECONOMIA DE 95% DE CRÉDITOS     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Verificar se está no diretório correto
if [ ! -f "package.json" ]; then
  echo -e "${RED}❌ ERRO: package.json não encontrado!${NC}"
  echo "   Execute este script na raiz do projeto."
  exit 1
fi

# Tamanho inicial
echo -e "${BLUE}📊 Analisando tamanho do projeto...${NC}"
INITIAL_SIZE=$(du -sh . 2>/dev/null | cut -f1)
echo -e "   Tamanho atual: ${YELLOW}$INITIAL_SIZE${NC}"
echo ""

# Contador de economia
TOTAL_SAVED=0

# 1. Remover node_modules (MAIOR ECONOMIA!)
echo -e "${YELLOW}[1/9] Removendo node_modules...${NC}"
if [ -d "node_modules" ]; then
  SIZE=$(du -sm node_modules 2>/dev/null | cut -f1)
  rm -rf node_modules/
  echo -e "${GREEN}✅ node_modules removido (~${SIZE}MB economizados)${NC}"
  TOTAL_SAVED=$((TOTAL_SAVED + SIZE))
else
  echo -e "${BLUE}ℹ️  node_modules já removido${NC}"
fi
echo ""

# 2. Remover dist
echo -e "${YELLOW}[2/6] Removendo build (dist/)...${NC}"
if [ -d "dist" ]; then
  SIZE=$(du -sh dist 2>/dev/null | cut -f1)
  rm -rf dist/
  echo -e "${GREEN}✅ dist/ removido ($SIZE)${NC}"
else
  echo -e "${BLUE}ℹ️  dist/ já removido${NC}"
fi
echo ""

# 3. Remover .cache
echo -e "${YELLOW}[3/6] Removendo cache (.cache/)...${NC}"
if [ -d ".cache" ]; then
  SIZE=$(du -sh .cache 2>/dev/null | cut -f1)
  rm -rf .cache/
  echo -e "${GREEN}✅ .cache/ removido ($SIZE)${NC}"
else
  echo -e "${BLUE}ℹ️  .cache/ já removido${NC}"
fi
echo ""

# 4. Remover logs
echo -e "${YELLOW}[4/6] Removendo logs...${NC}"
if [ -d "logs" ]; then
  rm -rf logs/
  echo -e "${GREEN}✅ logs/ removido${NC}"
else
  echo -e "${BLUE}ℹ️  logs/ já removido${NC}"
fi
find . -name "*.log" -type f -delete 2>/dev/null
echo -e "${GREEN}✅ Arquivos .log removidos${NC}"
echo ""

# 5. Remover arquivos temporários
echo -e "${YELLOW}[5/6] Removendo arquivos temporários...${NC}"
rm -rf .tmp/ tmp/ *.tmp 2>/dev/null
find . -name "*~" -type f -delete 2>/dev/null
find . -name ".DS_Store" -type f -delete 2>/dev/null
echo -e "${GREEN}✅ Arquivos temporários removidos${NC}"
echo ""

# 6. Remover Vite timestamps (IMPORTANTE!)
echo -e "${YELLOW}[6/9] Removendo Vite timestamps...${NC}"
COUNT=$(find . -name "vite.config.ts.timestamp-*" 2>/dev/null | wc -l)
if [ $COUNT -gt 0 ]; then
  SIZE=$(find . -name "vite.config.ts.timestamp-*" -exec du -ch {} + 2>/dev/null | grep total | cut -f1)
  find . -name "vite.config.ts.timestamp-*" -delete 2>/dev/null
  echo -e "${GREEN}✅ $COUNT arquivos Vite timestamp removidos ($SIZE)${NC}"
else
  echo -e "${BLUE}ℹ️  Nenhum timestamp do Vite encontrado${NC}"
fi
echo ""

# 7. Remover package-lock.json (opcional mas economiza espaço)
echo -e "${YELLOW}[7/9] Removendo package-lock.json...${NC}"
if [ -f "package-lock.json" ]; then
  SIZE=$(du -sh package-lock.json 2>/dev/null | cut -f1)
  rm -f package-lock.json
  echo -e "${GREEN}✅ package-lock.json removido ($SIZE)${NC}"
  echo -e "${CYAN}   ℹ️  Será regenerado com npm install${NC}"
else
  echo -e "${BLUE}ℹ️  package-lock.json já removido${NC}"
fi
echo ""

# 8. Remover .archived_docs (se existir)
echo -e "${YELLOW}[8/9] Removendo documentação arquivada...${NC}"
if [ -d ".archived_docs" ]; then
  SIZE=$(du -sh .archived_docs 2>/dev/null | cut -f1)
  rm -rf .archived_docs/
  echo -e "${GREEN}✅ .archived_docs/ removido ($SIZE)${NC}"
else
  echo -e "${BLUE}ℹ️  .archived_docs/ não encontrado${NC}"
fi
echo ""

# 9. Verificar .gitignore
echo -e "${YELLOW}[9/9] Verificando .gitignore...${NC}"
if [ -f ".gitignore" ]; then
  echo -e "${GREEN}✅ .gitignore encontrado${NC}"
  
  # Verificar entradas importantes
  if grep -q "node_modules" .gitignore; then
    echo -e "   ✅ node_modules está no .gitignore"
  else
    echo -e "${RED}   ⚠️  node_modules NÃO está no .gitignore!${NC}"
  fi
  
  if grep -q ".cache" .gitignore; then
    echo -e "   ✅ .cache está no .gitignore"
  else
    echo -e "${YELLOW}   ⚠️  .cache NÃO está no .gitignore${NC}"
  fi
  
  if grep -q "dist" .gitignore; then
    echo -e "   ✅ dist está no .gitignore"
  else
    echo -e "${YELLOW}   ⚠️  dist NÃO está no .gitignore${NC}"
  fi
  
  if grep -q ".archived_docs" .gitignore; then
    echo -e "   ✅ .archived_docs está no .gitignore"
  else
    echo -e "${YELLOW}   ⚠️  .archived_docs NÃO está no .gitignore${NC}"
  fi
else
  echo -e "${RED}❌ .gitignore NÃO encontrado!${NC}"
  echo -e "   Crie um .gitignore antes de exportar"
fi
echo ""

# Tamanho final
echo -e "${BLUE}📊 Calculando tamanho final...${NC}"
FINAL_SIZE=$(du -sh . 2>/dev/null | cut -f1)
echo -e "   Tamanho final: ${GREEN}$FINAL_SIZE${NC}"
echo ""

# Resumo
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✅ LIMPEZA CONCLUÍDA COM SUCESSO!                        ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}🎉 Projeto otimizado para export!${NC}"
echo ""
echo "📊 Resumo da Economia:"
echo -e "   Antes:  ${RED}$INITIAL_SIZE${NC}"
echo -e "   Depois: ${GREEN}$FINAL_SIZE${NC}"
if [ $TOTAL_SAVED -gt 0 ]; then
  echo -e "   ${CYAN}💰 Economia estimada: ~${TOTAL_SAVED}MB${NC}"
  PERCENT=$((TOTAL_SAVED * 100 / 1024))
  if [ $PERCENT -gt 80 ]; then
    echo -e "   ${GREEN}✨ Excelente! Economizou ~${PERCENT}% de espaço!${NC}"
  fi
fi
echo ""
echo "📝 Próximos passos:"
echo -e "   ${CYAN}1.${NC} Verifique se está tudo ok: ${YELLOW}git status${NC}"
echo -e "   ${CYAN}2.${NC} (Opcional) Commit: ${YELLOW}git add . && git commit -m \"Ready for export\"${NC}"
echo -e "   ${CYAN}3.${NC} Exporte para GitHub: ${YELLOW}git push origin main${NC}"
echo -e "   ${CYAN}4.${NC} Ao importar no Replit: ${RED}USE 'SKIP' (NÃO AGENT!)${NC}"
echo -e "   ${CYAN}5.${NC} Após importar execute: ${YELLOW}bash restore-after-import.sh${NC}"
echo ""
echo "📚 Documentação:"
echo -e "   • ${YELLOW}EXPORT_ZERO_CREDITOS.md${NC} - Guia completo (NOVO!)"
echo -e "   • ${YELLOW}QUICK_EXPORT_GUIDE.md${NC} - Guia rápido"
echo -e "   • ${YELLOW}CREDITS_OPTIMIZATION.md${NC} - Detalhes técnicos"
echo ""
echo -e "${GREEN}💡 Com este processo, você economiza ~95% dos créditos!${NC}"
echo ""
