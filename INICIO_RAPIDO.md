# ⚡ Inicio Rápido - GitHub Pages

## 🚀 Publicar en 3 Pasos

### **1. Crear Repositorio en GitHub**

1. Ve a: https://github.com/new
2. Nombre: `flujoapps-landing`
3. ✅ **Public** (importante para GitHub Pages gratis)
4. ❌ **NO marques** "Initialize with README"
5. Clic en **"Create repository"**

---

### **2. Subir Archivos**

#### **Opción A: Usando el Script (Windows)**

Doble clic en: `deploy-github.bat`

Sigue las instrucciones en pantalla.

#### **Opción B: Manualmente (Terminal)**

Abre terminal en la carpeta `landing-page`:

```bash
git init
git add .
git commit -m "Initial commit: Landing page"
git branch -M main
git remote add origin https://github.com/TU_USUARIO/flujoapps-landing.git
git push -u origin main
```

**Reemplaza `TU_USUARIO` con tu usuario de GitHub.**

---

### **3. Activar GitHub Pages**

1. Ve a tu repositorio: `https://github.com/TU_USUARIO/flujoapps-landing`
2. Clic en **"Settings"** (arriba)
3. Menú lateral: **"Pages"**
4. En **"Source"**:
   - Branch: `main`
   - Folder: `/ (root)`
5. Clic en **"Save"**

---

## ✅ ¡Listo!

Tu página estará disponible en:
```
https://TU_USUARIO.github.io/flujoapps-landing/
```

**Tiempo de activación:** 1-5 minutos

---

## 📝 Para Actualizar la Página

Cada vez que hagas cambios:

```bash
git add .
git commit -m "Descripción de cambios"
git push
```

Los cambios se reflejarán en 1-2 minutos.

---

## 🆘 ¿Problemas?

- **Error de autenticación:** Necesitas un Personal Access Token
  - GitHub → Settings → Developer settings → Personal access tokens
  - Crea uno con permisos `repo`

- **La página no carga:** Espera 5-10 minutos (primera vez)

- **Más ayuda:** Lee `GITHUB_PAGES.md` para guía completa

---

**¡Disfruta tu landing page en GitHub Pages!** 🎉

