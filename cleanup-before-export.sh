#!/bin/bash

echo "╔════════════════════════════════════════════════════════════╗"
echo "║  🧹 LIMPEZA PRÉ-EXPORT - OTIMIZAÇÃO DE CRÉDITOS          ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Tamanho inicial
echo -e "${BLUE}📊 Calculando tamanho inicial...${NC}"
INITIAL_SIZE=$(du -sh . 2>/dev/null | cut -f1)
echo -e "   Tamanho atual: ${YELLOW}$INITIAL_SIZE${NC}"
echo ""

# 1. Remover node_modules
echo -e "${YELLOW}[1/6] Removendo node_modules...${NC}"
if [ -d "node_modules" ]; then
  SIZE=$(du -sh node_modules 2>/dev/null | cut -f1)
  rm -rf node_modules/
  echo -e "${GREEN}✅ node_modules removido ($SIZE)${NC}"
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

# 6. Verificar .gitignore
echo -e "${YELLOW}[6/6] Verificando .gitignore...${NC}"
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
echo "║  ✅ LIMPEZA CONCLUÍDA                                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""
echo -e "${GREEN}🎉 Projeto otimizado para export!${NC}"
echo ""
echo "📊 Resumo:"
echo -e "   Antes:  ${YELLOW}$INITIAL_SIZE${NC}"
echo -e "   Depois: ${GREEN}$FINAL_SIZE${NC}"
echo ""
echo "📝 Próximos passos:"
echo "   1. Faça commit das mudanças (se necessário)"
echo "   2. Exporte para GitHub"
echo "   3. Ao importar no novo Replit, use 'Skip' (não Agent)"
echo "   4. Execute: bash restore-after-import.sh"
echo ""
echo "💡 Dica: Use QUICK_EXPORT_GUIDE.md para referência completa"
echo ""
