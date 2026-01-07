# ⚙️ Guía de Configuración Rápida

## 🔗 Enlaces a Configurar

### Apps Móviles

#### 1. Gestor de Créditos
**Archivo:** `index.html` (línea ~95)
```html
<a href="#" class="app-link">Descargar App →</a>
```
**Reemplazar con:**
- App Store: `https://apps.apple.com/app/id[TU_APP_ID]`
- Google Play: `https://play.google.com/store/apps/details?id=[TU_PACKAGE_ID]`

#### 2. Gestor de Propiedades
**Archivo:** `index.html` (línea ~115)
```html
<a href="#" class="app-link">Descargar App →</a>
```
**Reemplazar con:**
- App Store: `https://apps.apple.com/app/id6748422986` (ya tienes esta)
- Google Play: `https://play.google.com/store/apps/details?id=com.henryapper.flujopropietarioapp`

#### 3. Gestor de Automóviles
**Archivo:** `index.html` (línea ~135)
```html
<a href="#" class="app-link">Descargar App →</a>
```
**Reemplazar con:**
- Tus enlaces de descarga

### Software Web

#### 1. Gestión de Créditos Web
**Archivo:** `index.html` (línea ~175)
```html
<a href="#" class="software-link">Acceder al Software →</a>
```
**Reemplazar con:**
- URL de tu software web de créditos

#### 2. Gestor de Propiedades Web
**Archivo:** `index.html` (línea ~200)
```html
<a href="#" class="software-link">Acceder al Software →</a>
```
**Reemplazar con:**
- URL de tu software web de propiedades

## 📧 Información de Contacto

**Archivo:** `index.html` (línea ~245)

```html
<span>contacto@flujoapps.com</span>
<span>+1 (555) 123-4567</span>
```

**Reemplazar con:**
- Tu email real
- Tu teléfono real

## 🎨 Personalización de Colores

**Archivo:** `styles.css` (líneas 8-18)

```css
:root {
    --primary-color: #2563eb;      /* Azul principal */
    --secondary-color: #7c3aed;    /* Morado */
    --accent-color: #f59e0b;       /* Naranja/Amarillo */
    /* ... */
}
```

**Sugerencias de colores:**
- Azul profesional: `#2563eb`
- Verde éxito: `#10b981`
- Morado creativo: `#7c3aed`
- Naranja energía: `#f59e0b`

## 🏢 Nombre de la Empresa

**Buscar y reemplazar "FlujoApps" en:**
- `index.html` (múltiples lugares)
- Logo en navbar
- Footer
- Títulos

## 📝 Descripciones de Productos

Puedes personalizar las descripciones en `index.html`:

### Apps Móviles (líneas ~85-140)
- `app-description`: Descripción de cada app
- `feature-tag`: Características destacadas

### Software Web (líneas ~150-210)
- `software-description`: Descripción del software
- `feature-item`: Lista de características

## 🖼️ Agregar Imágenes (Opcional)

Si quieres agregar screenshots de tus apps:

1. Crea carpeta `images/` en `landing-page/`
2. Agrega tus imágenes
3. En `index.html`, reemplaza los emojis:

```html
<!-- Antes -->
<div class="app-icon">💳</div>

<!-- Después -->
<div class="app-icon">
    <img src="images/app-creditos.png" alt="Gestor de Créditos">
</div>
```

Y en `styles.css`:

```css
.app-icon img {
    width: 60px;
    height: 60px;
    object-fit: contain;
}
```

## 📧 Configurar Formulario de Contacto

### Opción 1: Formspree (Gratis, sin backend)

1. Ve a https://formspree.io/
2. Crea cuenta y obtén tu endpoint
3. En `script.js`, línea ~80, reemplaza:

```javascript
const response = await fetch('https://formspree.io/f/TU_FORM_ID', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
    },
    body: JSON.stringify(formData)
});
```

### Opción 2: EmailJS (Gratis, envía emails)

1. Ve a https://www.emailjs.com/
2. Configura tu servicio de email
3. Agrega el script de EmailJS en `index.html`
4. Configura el envío en `script.js`

## 🚀 Desplegar

### Opción 1: Netlify (Gratis)
1. Ve a https://netlify.com
2. Arrastra la carpeta `landing-page`
3. ¡Listo! Obtienes una URL gratis

### Opción 2: Vercel (Gratis)
1. Ve a https://vercel.com
2. Conecta tu repositorio o sube archivos
3. ¡Listo!

### Opción 3: GitHub Pages (Gratis)
1. Crea repositorio en GitHub
2. Sube los archivos
3. Activa GitHub Pages en Settings
4. ¡Listo!

### Opción 4: Tu propio hosting
1. Sube archivos vía FTP
2. Asegúrate de que `index.html` esté en la raíz
3. ¡Listo!

## ✅ Checklist de Configuración

- [ ] Actualizar enlaces de descarga de apps
- [ ] Actualizar enlaces de software web
- [ ] Cambiar información de contacto
- [ ] Personalizar colores (opcional)
- [ ] Cambiar nombre de empresa (opcional)
- [ ] Configurar formulario de contacto
- [ ] Agregar imágenes (opcional)
- [ ] Probar en móvil y desktop
- [ ] Desplegar en hosting

---

**¡Listo para usar!** 🎉

