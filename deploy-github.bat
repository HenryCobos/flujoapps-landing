@echo off
echo ========================================
echo   Publicar Landing Page en GitHub Pages
echo ========================================
echo.

REM Verificar si Git está instalado
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git no está instalado.
    echo Por favor, instala Git desde: https://git-scm.com/
    pause
    exit /b 1
)

echo [1/5] Inicializando Git...
if not exist .git (
    git init
    echo Git inicializado correctamente.
) else (
    echo Git ya está inicializado.
)

echo.
echo [2/5] Agregando archivos...
git add .

echo.
echo [3/5] Creando commit...
set /p commit_msg="Ingresa el mensaje del commit (o presiona Enter para usar 'Update landing page'): "
if "%commit_msg%"=="" set commit_msg=Update landing page
git commit -m "%commit_msg%"

echo.
echo [4/5] Configurando repositorio remoto...
echo.
echo IMPORTANTE: Necesitas crear el repositorio en GitHub primero.
echo 1. Ve a https://github.com/new
echo 2. Crea un repositorio PUBLICO llamado 'flujoapps-landing'
echo 3. NO inicialices con README
echo.
set /p github_user="Ingresa tu usuario de GitHub: "
if "%github_user%"=="" (
    echo [ERROR] Debes ingresar tu usuario de GitHub.
    pause
    exit /b 1
)

REM Verificar si ya existe el remote
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    git remote add origin https://github.com/%github_user%/flujoapps-landing.git
    echo Repositorio remoto agregado.
) else (
    echo El repositorio remoto ya existe. Actualizando...
    git remote set-url origin https://github.com/%github_user%/flujoapps-landing.git
)

echo.
echo [5/5] Subiendo a GitHub...
git branch -M main
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ADVERTENCIA] Error al subir. Posibles causas:
    echo - El repositorio no existe en GitHub
    echo - Problemas de autenticación (necesitas Personal Access Token)
    echo.
    echo Sigue las instrucciones en GITHUB_PAGES.md
) else (
    echo.
    echo ========================================
    echo   ¡Archivos subidos correctamente!
    echo ========================================
    echo.
    echo Ahora activa GitHub Pages:
    echo 1. Ve a: https://github.com/%github_user%/flujoapps-landing/settings/pages
    echo 2. En "Source", selecciona: Branch: main, Folder: / (root)
    echo 3. Guarda los cambios
    echo.
    echo Tu página estará disponible en:
    echo https://%github_user%.github.io/flujoapps-landing/
    echo.
)

pause

