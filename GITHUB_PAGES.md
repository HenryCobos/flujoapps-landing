# 🚀 Publicar Landing Page con GitHub Pages

## 📋 Guía Paso a Paso

### **Paso 1: Crear Repositorio en GitHub**

1. Ve a [GitHub.com](https://github.com) e inicia sesión
2. Haz clic en el botón **"+"** (arriba derecha) → **"New repository"**
3. Completa:
   - **Repository name:** `flujoapps-landing` (o el nombre que prefieras)
   - **Description:** "Landing page para FlujoApps - Apps móviles y software web"
   - **Visibility:** ✅ Public (necesario para GitHub Pages gratis)
   - ❌ **NO marques** "Initialize with README"
4. Haz clic en **"Create repository"**

---

### **Paso 2: Inicializar Git en tu Proyecto**

Abre tu terminal en la carpeta `landing-page` y ejecuta:

```bash
# Inicializar Git
git init

# Agregar todos los archivos
git add .

# Hacer el primer commit
git commit -m "Initial commit: Landing page FlujoApps"
```

---

### **Paso 3: Conectar con GitHub**

En la terminal, ejecuta (reemplaza `TU_USUARIO` con tu usuario de GitHub):

```bash
# Agregar el repositorio remoto
git remote add origin https://github.com/TU_USUARIO/flujoapps-landing.git

# Cambiar a rama main (si es necesario)
git branch -M main

# Subir archivos a GitHub
git push -u origin main
```

**Nota:** Si GitHub te pide autenticación:
- Usa un **Personal Access Token** (no tu contraseña)
- Crea uno en: GitHub → Settings → Developer settings → Personal access tokens

---

### **Paso 4: Activar GitHub Pages**

1. Ve a tu repositorio en GitHub
2. Haz clic en **"Settings"** (Configuración)
3. En el menú lateral, busca **"Pages"**
4. En **"Source"**, selecciona:
   - **Branch:** `main`
   - **Folder:** `/ (root)`
5. Haz clic en **"Save"**

---

### **Paso 5: ¡Listo!**

GitHub Pages generará una URL automáticamente:

**Tu URL será:**
```
https://TU_USUARIO.github.io/flujoapps-landing/
```

**Tiempo de activación:** 1-5 minutos

---

## 🔧 Configuración Adicional (Opcional)

### **Usar un Dominio Personalizado**

Si tienes un dominio propio (ej: `flujoapps.com`):

1. En GitHub Pages Settings, agrega tu dominio en **"Custom domain"**
2. Crea un archivo `CNAME` en la raíz del repositorio:

```bash
echo "www.flujoapps.com" > CNAME
git add CNAME
git commit -m "Add custom domain"
git push
```

3. Configura los DNS de tu dominio:
   - Tipo: `CNAME`
   - Nombre: `www`
   - Valor: `TU_USUARIO.github.io`

---

## 📝 Comandos Rápidos para Futuras Actualizaciones

Cada vez que quieras actualizar la página:

```bash
# Agregar cambios
git add .

# Hacer commit
git commit -m "Descripción de los cambios"

# Subir a GitHub
git push
```

Los cambios se reflejarán en GitHub Pages en 1-2 minutos.

---

## ✅ Checklist

- [ ] Repositorio creado en GitHub
- [ ] Archivos subidos con `git push`
- [ ] GitHub Pages activado en Settings
- [ ] URL funcionando (https://TU_USUARIO.github.io/flujoapps-landing/)
- [ ] Página se ve correctamente en móvil y desktop

---

## 🐛 Solución de Problemas

### **La página no carga**
- Espera 5-10 minutos (primera vez puede tardar)
- Verifica que GitHub Pages esté activado en Settings
- Revisa que el archivo `index.html` esté en la raíz del repositorio

### **Error 404**
- Verifica que la rama sea `main` (no `master`)
- Asegúrate de que `index.html` esté en la raíz
- Revisa la configuración en Settings → Pages

### **Los cambios no se reflejan**
- Espera 1-2 minutos (GitHub Pages tiene cache)
- Verifica que hayas hecho `git push`
- Fuerza recarga del navegador (Ctrl+F5)

---

## 🎉 ¡Listo!

Tu landing page estará disponible públicamente en:
**https://TU_USUARIO.github.io/flujoapps-landing/**

**Ventajas de GitHub Pages:**
- ✅ Gratis
- ✅ HTTPS automático
- ✅ Actualizaciones instantáneas
- ✅ Sin límites de ancho de banda
- ✅ Dominio personalizado opcional

---

**¿Necesitas ayuda?** Revisa la documentación oficial:
https://docs.github.com/en/pages

