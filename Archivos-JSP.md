## JSP - Resumen de Expression Language y JSTL

## ¿Qué son los JSP?

**JSP (JavaServer Pages)** son páginas web dinámicas que combinan HTML estático con código para mostrar datos. Se ejecutan en el servidor y generan HTML que se envía al navegador del cliente.

**Características principales:**
- Se compilan automáticamente en servlets
- Permiten mostrar datos dinámicos dentro del HTML, usando **Expression Language (EL)** y **JSTL**, sin escribir código Java directamente en la vista
- Facilitan la separación entre presentación y lógica
- Son parte de la **Vista** en el patrón MVC

## Sintaxis básica de JSP

### 1. Directivas JSP

```jsp
<%@ directiva atributo="valor" %>
```

**Ejemplos usados en nuestro proyecto:**
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
```

**¿Para qué sirven?**
- `contentType`: Define el tipo de contenido y codificación
- `taglib`: Habilita las etiquetas JSTL (como `<c:if>` y `<c:forEach>`) en el JSP

### 2. Expression Language (EL) — mostrar valores

```jsp
${expresión}
```

EL es la forma moderna y recomendada de mostrar datos en un JSP. Reemplaza lo que antes se escribía como código Java embebido.

**Ejemplos usados:**
```jsp
${pageContext.request.contextPath}
${persona.codigo}
${persona.nombre}
${requestScope.error}
```

### 3. JSTL Core — lógica de presentación

JSTL (JavaServer Standard Tag Library) aporta etiquetas para condicionales e iteraciones, sin necesitar código Java en el JSP.

```jsp
<c:if test="condición">
    ...
</c:if>

<c:forEach var="item" items="${coleccion}">
    ...
</c:forEach>
```

## Objetos y datos accesibles con EL

### `pageContext.request.contextPath`
```jsp
${pageContext.request.contextPath}   <!-- Obtiene la ruta base de la app -->
```

### `requestScope`
```jsp
${requestScope.personas}   <!-- Obtiene el atributo "personas" del request -->
${requestScope.persona}    <!-- Obtiene el atributo "persona" del request -->
```

> 💡 Si el atributo se llama igual que una variable EL implícita, también se puede acceder directo por su nombre: `${personas}`, `${persona}`. Usar `requestScope.` de forma explícita deja más claro de dónde viene el dato.

## Patrones comunes en nuestros JSP

### 1. Configuración inicial (común en todos)
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
```

### 2. Enlaces y formularios con contextPath
```jsp
<!-- Enlaces -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css" />
<a href="${pageContext.request.contextPath}/persona?action=agregar">

<!-- Formularios -->
<form action="${pageContext.request.contextPath}/persona" method="post">
```

### 3. Mostrar listas de datos
```jsp
<c:if test="${not empty requestScope.personas}">
    <c:forEach var="p" items="${requestScope.personas}">
        <tr>
            <td>${p.codigo}</td>
            <td>${p.nombre}</td>
        </tr>
    </c:forEach>
</c:if>
<c:if test="${empty requestScope.personas}">
    <tr><td colspan="3">No hay datos</td></tr>
</c:if>
```

### 4. Campos de formulario precargados
```jsp
<!-- Campo normal -->
<input type="text" name="nombre" required />

<!-- Campo precargado -->
<input type="text" name="nombre" value="${persona.nombre}" required />

<!-- Campo readonly -->
<input type="number" name="codigo" value="${persona.codigo}" readonly required />
```

## Análisis por JSP del proyecto

### **index.jsp**
- JSP básico con HTML estático
- Uso de `contextPath` para navegación
- Enlaces a diferentes secciones del CRUD

### **persona-form.jsp** (Agregar)
- Formulario con campos vacíos
- `action="agregar"` hidden
- Validaciones HTML5 (`required`)
- Botones de submit y cancelar

### **persona-editar.jsp** (Editar)
- Formulario con campos precargados
- `action="editar"` hidden
- Campo código en `readonly`
- Uso de `${persona.propiedad}` con EL

### **persona-lista.jsp** (Listar)
- Iteración con `<c:forEach>`
- EL para mostrar datos
- Formularios inline para eliminar
- Confirmación JavaScript
- Manejo de listas vacías con `<c:if>`

## Buenas prácticas con EL y JSTL

### 1. Codificación UTF-8
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
```

### 2. URLs relativas robustas
```jsp
${pageContext.request.contextPath}/css/styles.css
```

### 3. Validación del lado cliente
```jsp
<input type="text" name="nombre" required />
onclick="return confirm('¿Eliminar el registro ${p.nombre}?');"
```

### 4. Separación de responsabilidades
- JSP solo para **presentación**, usando EL y JSTL
- Lógica de negocio en el **controlador**
- Datos desde **atributos del request**

### 5. Manejo de estados vacíos
```jsp
<c:if test="${not empty requestScope.personas}">
    <!-- mostrar datos -->
</c:if>
<c:if test="${empty requestScope.personas}">
    <!-- mensaje de "no hay datos" -->
</c:if>
```

## Flujo de datos en JSP

```
Controlador → request.setAttribute("datos", objeto)
    ↓
JSP → accede al atributo con EL
    ↓
EL / JSTL → ${objeto.propiedad}, <c:forEach>, <c:if>
    ↓
HTML generado → enviado al navegador
```

## Errores comunes a evitar

❌ **Olvidar declarar el taglib:**
```jsp
<c:if test="${not empty persona}">   <!-- Error: c:if no reconocido -->
```

✅ **Declarar el taglib al principio del JSP:**
```jsp
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
```

❌ **URLs hardcodeadas:**
```jsp
<form action="/persona" method="post"> <!-- Error -->
```

✅ **URLs con contextPath:**
```jsp
<form action="${pageContext.request.contextPath}/persona" method="post">
```

> 💡 Con EL no hace falta validar objetos nulos a mano: `${persona.nombre}` no rompe la página si `persona` es `null`, simplemente no muestra nada. Esta es una de las ventajas de EL frente a escribir el acceso a los datos directamente.

---

## 📌 Un dato histórico

Antes de que existieran EL y JSTL, los JSP se escribían con **scriptlets** (`<% código Java %>`), mezclando Java directamente en el HTML. Hoy esa práctica está en desuso porque dificulta la lectura, el mantenimiento y las pruebas — por eso en este curso se enseña directamente con EL y JSTL desde el principio. Es posible que en código antiguo (o en internet) te encuentres con scriptlets; si eso pasa, lo esperable es reescribirlos con EL/JSTL, no copiarlos.

---

## 📋 Palabras clave

`JSP` · `JavaServer Pages` · `Expression Language` · `EL` · `${variable}` · `JSTL` · `taglib` · `c:if` · `c:forEach` · `requestScope` · `contentType` · `UTF-8` · `Vista MVC` · `contextPath`

---

🧠 **[Autoevaluación — JSP](auto-jsp)**

---

← [Ciclo de una petición web](Ciclo-de-una-peticion-web) · [🏠 Inicio](Home) · [¿Qué es un Servlet? →](Servlet)
