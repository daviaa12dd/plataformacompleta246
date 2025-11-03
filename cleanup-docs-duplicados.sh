#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  📚 LIMPEZA DE DOCUMENTAÇÃO DUPLICADA                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}📊 Análise de documentação...${NC}"
TOTAL_MD=$(find . -name "*.md" | wc -l)
TOTAL_SIZE=$(find . -name "*.md" -exec du -ch {} + 2>/dev/null | tail -1 | awk '{print $1}')
echo "   Total de arquivos .md: $TOTAL_MD"
echo "   Tamanho total: $TOTAL_SIZE"
echo ""

# ARQUIVOS ESSENCIAIS (não remover)
KEEP_FILES=(
  "./README.md"
  "./DOCUMENTATION.md"
  "./GUIA_EXPORT_IMPORT_OTIMIZADO.md"
  "./replit.md"
)

echo -e "${GREEN}✅ Arquivos que serão PRESERVADOS:${NC}"
for file in "${KEEP_FILES[@]}"; do
  if [ -f "$file" ]; then
    SIZE=$(du -h "$file" | awk '{print $1}')
    echo "   - $file ($SIZE)"
  fi
done
echo ""

# ARQUIVOS PARA ARQUIVAR (podem ser removidos)
echo -e "${YELLOW}📦 Arquivos que podem ser REMOVIDOS (duplicados/antigos):${NC}"

# Criar pasta de arquivo se não existir
mkdir -p .archived_docs

REMOVED_COUNT=0
REMOVED_SIZE=0

# Lista de arquivos duplicados/antigos
REMOVE_FILES=(
  "./COMO_ADICIONAR_FORMULARIOS.md"
  "./CREDITOS_RESUMO.md"
  "./CREDITS_OPTIMIZATION.md"
  "./DOCUMENTATION_INDEX.md"
  "./EVOLUTION_API_CHATS_FIX.md"
  "./EVOLUTION_API_DEBUGGING_COMPLETE.md"
  "./EVOLUTION_API_FIXES_COMPLETE.md"
  "./EVOLUTION_API_SETUP_COMPLETO.md"
  "./FORMULARIO_INDEX.md"
  "./FORMULARIO_INTEGRATION_GUIDE.md"
  "./GIT_BACKUP_CONSOLIDADO.md"
  "./GUIA_RAPIDO_VISUAL.md"
  "./QUICK_EXPORT_GUIDE.md"
  "./REPLIT_BACKUPS_INFO.md"
  "./SETUP_COMPLETE.md"
  "./SUPABASE_INTEGRATION_GUIDE.md"
)

for file in "${REMOVE_FILES[@]}"; do
  if [ -f "$file" ]; then
    SIZE=$(du -h "$file" | awk '{print $1}')
    echo "   - $file ($SIZE)"
    
    # Mover para .archived_docs em vez de deletar
    mv "$file" .archived_docs/
    ((REMOVED_COUNT++))
  fi
done

# Arquivar documentação em attached_assets
if [ -d "attached_assets" ]; then
  echo ""
  echo -e "${YELLOW}📦 Arquivando documentos em attached_assets...${NC}"
  
  # Mover arquivos .md de attached_assets para .archived_docs
  find attached_assets -name "*.md" -type f | while read file; do
    SIZE=$(du -h "$file" | awk '{print $1}')
    echo "   - $file ($SIZE)"
    mkdir -p ".archived_docs/$(dirname "$file")"
    mv "$file" ".archived_docs/$file"
    ((REMOVED_COUNT++))
  done
fi

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║  ✨ LIMPEZA CONCLUÍDA                                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Estatísticas finais
NEW_TOTAL_MD=$(find . -name "*.md" -not -path "./.archived_docs/*" | wc -l)
NEW_SIZE=$(find . -name "*.md" -not -path "./.archived_docs/*" -exec du -ch {} + 2>/dev/null | tail -1 | awk '{print $1}')

echo -e "${GREEN}📊 Resultado:${NC}"
echo "   Antes: $TOTAL_MD arquivos .md ($TOTAL_SIZE)"
echo "   Depois: $NEW_TOTAL_MD arquivos .md ($NEW_SIZE)"
echo "   Removidos: $REMOVED_COUNT arquivos"
echo ""
echo -e "${BLUE}💡 Arquivos movidos para:${NC} .archived_docs/"
echo "   (adicione .archived_docs/ ao .gitignore para não exportar)"
echo ""
echo -e "${GREEN}✅ Documentação otimizada!${NC}"
echo ""
echo "📝 Arquivos mantidos (essenciais):"
echo "   1. README.md - Overview do projeto"
echo "   2. DOCUMENTATION.md - Documentação técnica completa"  
echo "   3. GUIA_EXPORT_IMPORT_OTIMIZADO.md - Guia de export/import"
echo "   4. replit.md - Histórico do projeto"
echo ""
