# 🚀 Landing Page - FlujoApps

Landing page moderna y responsive para mostrar tus aplicaciones móviles y software web.

## 📱 Productos Incluidos

### Apps Móviles
- 💳 **Gestor de Créditos** - Control y gestión de créditos
- 🏠 **Gestor de Propiedades** - Administración de propiedades inmobiliarias
- 🚗 **Gestor de Automóviles** - Gestión de flota de vehículos

### Software Web
- 💼 **Gestión de Créditos Web** - Plataforma web completa para créditos
- 🏢 **Gestor de Propiedades Web** - Sistema web para administración de propiedades

## 🎨 Características

- ✅ Diseño moderno y profesional
- ✅ Totalmente responsive (móvil, tablet, desktop)
- ✅ Animaciones suaves y transiciones
- ✅ Navegación suave entre secciones
- ✅ Formulario de contacto funcional
- ✅ Optimizado para SEO
- ✅ Carga rápida

## 📂 Estructura de Archivos

```
landing-page/
├── index.html      # Estructura HTML principal
├── styles.css      # Estilos CSS
├── script.js       # JavaScript para interactividad
└── README.md       # Este archivo
```

## 🚀 Cómo Usar

### Opción 1: Abrir directamente
1. Abre `index.html` en tu navegador
2. ¡Listo! La página debería funcionar correctamente

### Opción 2: Servidor local (recomendado)
```bash
# Con Python 3
python -m http.server 8000

# Con Node.js (http-server)
npx http-server

# Con PHP
php -S localhost:8000
```

Luego abre: `http://localhost:8000`

### Opción 3: Desplegar en hosting
1. Sube todos los archivos a tu servidor web
2. Asegúrate de que `index.html` esté en la raíz
3. ¡Listo!

## ✏️ Personalización

### Cambiar Enlaces de Descarga

En `index.html`, busca las secciones de apps y actualiza:

```html
<a href="#" class="app-link">Descargar App →</a>
```

Reemplaza `#` con:
- **App Store iOS**: `https://apps.apple.com/app/id123456789`
- **Google Play**: `https://play.google.com/store/apps/details?id=com.tuapp`
- **Tu sitio web**: `https://tu-sitio.com/descargar`

### Cambiar Enlaces de Software Web

```html
<a href="#" class="software-link">Acceder al Software →</a>
```

Reemplaza `#` con la URL de tu software web.

### Cambiar Información de Contacto

En `index.html`, sección de contacto:

```html
<span>contacto@flujoapps.com</span>
<span>+1 (555) 123-4567</span>
```

### Cambiar Colores

En `styles.css`, busca las variables CSS al inicio:

```css
:root {
    --primary-color: #2563eb;
    --secondary-color: #7c3aed;
    --accent-color: #f59e0b;
    /* ... más colores ... */
}
```

### Cambiar Nombre de la Empresa

Busca y reemplaza "FlujoApps" en:
- `index.html` (logo, títulos, footer)
- `styles.css` (si es necesario)

## 📧 Configurar Formulario de Contacto

El formulario actualmente muestra una alerta. Para conectarlo a un backend:

1. En `script.js`, busca el comentario `// In production, replace...`
2. Descomenta el código de `fetch` y configura tu endpoint:

```javascript
const response = await fetch('https://tu-api.com/contact', {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
    },
    body: JSON.stringify(formData)
});
```

### Alternativas sin Backend

- **Formspree**: https://formspree.io/
- **Netlify Forms**: Si despliegas en Netlify
- **EmailJS**: https://www.emailjs.com/

## 🎯 SEO

La página incluye:
- Meta tags básicos
- Estructura semántica HTML5
- Títulos y descripciones apropiados

Para mejorar SEO:
1. Agrega más meta tags en `<head>`
2. Agrega Open Graph tags para redes sociales
3. Crea un `sitemap.xml`
4. Agrega `robots.txt`

## 📱 Responsive Design

La página está optimizada para:
- 📱 Móviles (320px+)
- 📱 Tablets (768px+)
- 💻 Desktop (1024px+)
- 🖥️ Pantallas grandes (1440px+)

## 🌐 Navegadores Soportados

- ✅ Chrome (últimas 2 versiones)
- ✅ Firefox (últimas 2 versiones)
- ✅ Safari (últimas 2 versiones)
- ✅ Edge (últimas 2 versiones)

## 📝 Notas

- Los iconos usan emojis nativos (no requiere librerías)
- Las fuentes usan Google Fonts (Inter)
- No requiere frameworks externos
- Compatible con todos los navegadores modernos

## 🔧 Próximas Mejoras (Opcional)

- [ ] Agregar imágenes reales de las apps
- [ ] Integrar Google Analytics
- [ ] Agregar testimonios de clientes
- [ ] Agregar sección de precios
- [ ] Agregar blog/noticias
- [ ] Agregar modo oscuro
- [ ] Agregar más animaciones

## 📄 Licencia

Este proyecto es de uso libre. Siéntete libre de modificarlo según tus necesidades.

## 💬 Soporte

Si tienes preguntas o necesitas ayuda, no dudes en contactar.

---

**Desarrollado con ❤️ para FlujoApps**

