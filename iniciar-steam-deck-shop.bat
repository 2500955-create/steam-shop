@echo off
setlocal
cd /d "%~dp0"

echo ========================================
echo   STEAM DECK SHOP - INICIALIZADOR
echo ========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo ERRO: Node.js nao foi encontrado.
  echo Instale o Node.js em https://nodejs.org/
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Instalando dependencias...
  call npm install
  if errorlevel 1 (
    echo ERRO ao instalar as dependencias.
    pause
    exit /b 1
  )
)

echo Iniciando Steam Deck Shop...
echo Acesse http://localhost:3000 no navegador.
echo Para parar, pressione Ctrl+C.
echo.
call npm run dev -- --host 0.0.0.0 --port 3000
pause
