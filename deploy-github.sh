#!/bin/bash

echo "========================================"
echo "  Publicar Landing Page en GitHub Pages"
echo "========================================"
echo ""

# Verificar si Git está instalado
if ! command -v git &> /dev/null; then
    echo "[ERROR] Git no está instalado."
    echo "Por favor, instala Git desde: https://git-scm.com/"
    exit 1
fi

echo "[1/5] Inicializando Git..."
if [ ! -d .git ]; then
    git init
    echo "Git inicializado correctamente."
else
    echo "Git ya está inicializado."
fi

echo ""
echo "[2/5] Agregando archivos..."
git add .

echo ""
echo "[3/5] Creando commit..."
read -p "Ingresa el mensaje del commit (o presiona Enter para usar 'Update landing page'): " commit_msg
if [ -z "$commit_msg" ]; then
    commit_msg="Update landing page"
fi
git commit -m "$commit_msg"

echo ""
echo "[4/5] Configurando repositorio remoto..."
echo ""
echo "IMPORTANTE: Necesitas crear el repositorio en GitHub primero."
echo "1. Ve a https://github.com/new"
echo "2. Crea un repositorio PUBLICO llamado 'flujoapps-landing'"
echo "3. NO inicialices con README"
echo ""
read -p "Ingresa tu usuario de GitHub: " github_user
if [ -z "$github_user" ]; then
    echo "[ERROR] Debes ingresar tu usuario de GitHub."
    exit 1
fi

# Verificar si ya existe el remote
if git remote get-url origin &> /dev/null; then
    echo "El repositorio remoto ya existe. Actualizando..."
    git remote set-url origin "https://github.com/$github_user/flujoapps-landing.git"
else
    git remote add origin "https://github.com/$github_user/flujoapps-landing.git"
    echo "Repositorio remoto agregado."
fi

echo ""
echo "[5/5] Subiendo a GitHub..."
git branch -M main
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "========================================"
    echo "  ¡Archivos subidos correctamente!"
    echo "========================================"
    echo ""
    echo "Ahora activa GitHub Pages:"
    echo "1. Ve a: https://github.com/$github_user/flujoapps-landing/settings/pages"
    echo "2. En 'Source', selecciona: Branch: main, Folder: / (root)"
    echo "3. Guarda los cambios"
    echo ""
    echo "Tu página estará disponible en:"
    echo "https://$github_user.github.io/flujoapps-landing/"
    echo ""
else
    echo ""
    echo "[ADVERTENCIA] Error al subir. Posibles causas:"
    echo "- El repositorio no existe en GitHub"
    echo "- Problemas de autenticación (necesitas Personal Access Token)"
    echo ""
    echo "Sigue las instrucciones en GITHUB_PAGES.md"
fi

