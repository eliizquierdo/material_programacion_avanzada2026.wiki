## JSP - Resumen de Métodos y Expresiones

## ¿Qué son los JSP?

**JSP (JavaServer Pages)** son páginas web dinámicas que combinan HTML estático con código Java. Se ejecutan en el servidor y generan HTML que se envía al navegador del cliente.

**Características principales:**
- Se compilan automáticamente en servlets
- Permiten embeber código Java en HTML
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
<%@ page import="java.util.List" %>
<%@ page import="modelo.vo.PersonaVO" %>
```

**¿Para qué sirven?**
- `contentType`: Define el tipo de contenido y codificación
- `import`: Importa clases Java necesarias

### 2. Scriptlets (código Java)

```jsp
<% código java %>
```

**Ejemplos usados:**
```jsp
<%
String baseURL = request.getContextPath();
List<PersonaVO> listaPersonas = (List<PersonaVO>) request.getAttribute("personas");
%>

<%
if (listaPersonas != null && !listaPersonas.isEmpty()) {
    for (PersonaVO p : listaPersonas) {
%>
    <!-- HTML aquí -->
<%
    }
}
%>
```

### 3. Expresiones JSP (mostrar valores)

```jsp
<%= expresión_java %>
```

**Ejemplos usados:**
```jsp
<%= baseURL %>
<%= p.getCodigo() %>
<%= p.getNombre() %>
<%= persona.getCodigo() %>
<%= persona.getNombre() %>
```

## Objetos implícitos utilizados

### `request`
```jsp
<%= request.getContextPath() %>          // Obtiene la ruta base de la app
<%= request.getAttribute("personas") %>   // Obtiene atributo del request
<%= request.getAttribute("persona") %>    // Obtiene objeto persona
```

## Patrones comunes en nuestros JSP

### 1. Configuración inicial (común en todos)
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%
String baseURL = request.getContextPath();
%>
```

### 2. Enlaces y formularios con baseURL
```jsp
<!-- Enlaces -->
<link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
<a href="<%= baseURL %>/persona?action=agregar">

<!-- Formularios -->
<form action="<%= baseURL %>/persona" method="post">
```

### 3. Mostrar listas de datos
```jsp
<%
if (listaPersonas != null && !listaPersonas.isEmpty()) {
    for (PersonaVO p : listaPersonas) {
%>
    <tr>
        <td><%= p.getCodigo() %></td>
        <td><%= p.getNombre() %></td>
    </tr>
<%
    }
} else {
%>
    <tr><td colspan="3">No hay datos</td></tr>
<%
}
%>
```

### 4. Campos de formulario precargados
```jsp
<!-- Campo normal -->
<input type="text" name="nombre" required />

<!-- Campo precargado -->
<input type="text" name="nombre" value="<%= persona.getNombre() %>" required />

<!-- Campo readonly -->
<input type="number" name="codigo" value="<%= persona.getCodigo() %>" readonly required />
```

## Análisis por JSP del proyecto

### **index.jsp**
- JSP básico con HTML estático
- Uso de `baseURL` para navegación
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
- Uso de `request.getAttribute("persona")`

### **persona-lista.jsp** (Listar)
- Iteración con bucle `for`
- Expresiones para mostrar datos
- Formularios inline para eliminar
- Confirmación JavaScript
- Manejo de listas vacías

## Mejores prácticas aplicadas

### 1. Codificación UTF-8
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
```

### 2. URLs relativas robustas
```jsp
String baseURL = request.getContextPath();
href="<%= baseURL %>/css/styles.css"
```

### 3. Validación del lado cliente
```jsp
<input type="text" name="nombre" required />
onclick="return confirm('¿Eliminar el registro <%= p.getNombre() %>?');"
```

### 4. Separación de responsabilidades
- JSP solo para **presentación**
- Lógica de negocio en el **controlador**
- Datos desde **atributos del request**

### 5. Manejo de estados vacíos
```jsp
<%
if (listaPersonas != null && !listaPersonas.isEmpty()) {
    // mostrar datos
} else {
    // mensaje de "no hay datos"
}
%>
```

## Flujo de datos en JSP

```
Controlador → request.setAttribute("datos", objeto)
    ↓
JSP → request.getAttribute("datos")
    ↓
Expresiones JSP → <%= objeto.getPropiedad() %>
    ↓
HTML generado → enviado al navegador
```

## Errores comunes a evitar

❌ **No usar casting correcto:**
```jsp
PersonaVO persona = request.getAttribute("persona"); // Error
```

✅ **Casting correcto:**
```jsp
PersonaVO persona = (PersonaVO) request.getAttribute("persona");
```

❌ **URLs hardcodeadas:**
```jsp
<form action="/persona" method="post"> <!-- Error -->
```

✅ **URLs con baseURL:**
```jsp
<form action="<%= baseURL %>/persona" method="post">
```

❌ **No validar objetos nulos:**
```jsp
<%= persona.getNombre() %> <!-- Error si persona es null -->
```

✅ **Validar antes de usar:**
```jsp
<% if (persona != null) { %>
    <%= persona.getNombre() %>
<% } %>
```

---

## 📋 Palabras clave

`JSP` · `JavaServer Pages` · `scriptlet` · `expresión JSP` · `directiva` · `Expression Language` · `EL` · `${variable}` · `request.getAttribute` · `contentType` · `UTF-8` · `Vista MVC` · `baseURL` · `getContextPath`

---

🧠 **[Autoevaluación — JSP](auto-jsp)**

---

← [Ciclo de una petición web](Ciclo-de-una-peticion-web) · [🏠 Inicio](Home) · [¿Qué es un Servlet? →](Servlet)
