#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

echo "========================================"
echo "  STEAM DECK SHOP - INICIALIZADOR"
echo "========================================"
echo

if ! command -v node >/dev/null 2>&1; then
  echo "ERRO: Node.js nao foi encontrado."
  echo "Instale o Node.js pelo Discover ou pelo gerenciador de pacotes."
  exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "ERRO: npm nao foi encontrado."
  exit 1
fi

if [ ! -d "node_modules" ]; then
  echo "Instalando dependencias..."
  npm install
fi

echo "Iniciando Steam Deck Shop..."
echo "Abra http://localhost:3000 no navegador."
echo "Para parar, pressione Ctrl+C."
echo
npm run dev -- --host 0.0.0.0 --port 3000
