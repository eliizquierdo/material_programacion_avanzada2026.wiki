## JSP con Scriptlets
 
> ⚠️ **Nota sobre este enfoque:** Los scriptlets son la forma *original* de escribir JSP — mezclar código Java directamente en el HTML. Hoy están en desuso porque dificultan la lectura y el mantenimiento. En este curso se trabaja con **EL y JSTL** (ver [¿Qué es un archivo JSP?](Archivos-JSP)), que es el enfoque moderno y recomendado. Esta página existe para que se pueda reconocer y entender código legado o ejemplos encontrados en internet.
 
---
 
## ¿Qué son los scriptlets?
 
Un **scriptlet** es un bloque de código Java embebido directamente en un archivo JSP. La sintaxis básica es:
 
```jsp
<% código java %>
```
 
Esto permitía escribir cualquier instrucción Java dentro del HTML de la vista. La idea era conveniente en un principio, pero resultó problemática a medida que las aplicaciones crecían.
 
---
 
## Sintaxis básica con scriptlets
 
### 1. Directivas JSP
 
```jsp
<%@ directiva atributo="valor" %>
```
 
**Ejemplos:**
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.vo.PersonaVO" %>
```
 
**¿Para qué sirven?**
- `contentType`: Define el tipo de contenido y codificación
- `import`: Importa clases Java necesarias en el JSP
### 2. Scriptlets — código Java embebido
 
```jsp
<% código java %>
```
 
**Ejemplo:**
```jsp
<%
String baseURL = request.getContextPath();
List<PersonaVO> listaPersonas = (List<PersonaVO>) request.getAttribute("personas");
%>
```
 
### 3. Expresiones JSP — mostrar valores
 
```jsp
<%= expresión_java %>
```
 
Las expresiones evalúan Java y escriben el resultado directamente en el HTML.
 
**Ejemplos:**
```jsp
<%= baseURL %>
<%= p.getCodigo() %>
<%= p.getNombre() %>
```
 
---
 
## Objetos implícitos en JSP
 
Los archivos JSP tienen acceso a ciertos objetos sin necesidad de declararlos:
 
| Objeto | Uso habitual |
| :--- | :--- |
| `request` | Acceder a parámetros y atributos del request |
| `response` | Manipular la respuesta HTTP |
| `session` | Datos de sesión del usuario |
| `out` | Escribir directamente en la salida HTML |
 
**Ejemplo con `request`:**
```jsp
<%= request.getContextPath() %>          <!-- Obtiene la ruta base de la app -->
<%= request.getAttribute("personas") %>  <!-- Obtiene atributo del request -->
```
 
---
 
## Patrones comunes con scriptlets
 
### 1. Configuración inicial
 
```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.vo.PersonaVO" %>
<%
String baseURL = request.getContextPath();
%>
```
 
### 2. URLs con baseURL
 
```jsp
<link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
<a href="<%= baseURL %>/persona?action=agregar">Agregar</a>
<form action="<%= baseURL %>/persona" method="post">
```
 
### 3. Mostrar una lista de datos
 
```jsp
<%
List<PersonaVO> listaPersonas = (List<PersonaVO>) request.getAttribute("personas");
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
<!-- Campo con valor desde el servidor -->
<input type="text" name="nombre" value="<%= persona.getNombre() %>" required />
 
<!-- Campo readonly -->
<input type="number" name="codigo" value="<%= persona.getCodigo() %>" readonly required />
```
 
---
 
## Errores comunes con scriptlets
 
❌ **Olvidar el casting al recuperar atributos:**
```jsp
PersonaVO persona = request.getAttribute("persona"); // Error de compilación
```
 
✅ **Casting correcto:**
```jsp
PersonaVO persona = (PersonaVO) request.getAttribute("persona");
```
 
❌ **URLs hardcodeadas:**
```jsp
<form action="/persona" method="post"> <!-- Puede romperse según el contexto de la app -->
```
 
✅ **URLs con baseURL:**
```jsp
<form action="<%= baseURL %>/persona" method="post">
```
 
❌ **No validar nulos antes de usar el objeto:**
```jsp
<%= persona.getNombre() %> <!-- NullPointerException si persona es null -->
```
 
✅ **Validar antes de usar:**
```jsp
<% if (persona != null) { %>
    <%= persona.getNombre() %>
<% } %>
```
 
---
 
## ¿Por qué se dejaron de usar?
 
El principal problema de los scriptlets es que **mezclan Java con HTML** en el mismo archivo. Esto tiene varias consecuencias:
 
- El archivo se vuelve difícil de leer cuando la lógica crece
- El código Java del JSP no se puede probar de forma independiente
- El diseñador de la vista necesita entender Java para modificar la página
- Cualquier error en el código Java rompe la presentación completa
Por eso la comunidad Java adoptó **Expression Language (EL)** y **JSTL**, que logran lo mismo sin escribir una sola línea de Java en el JSP. Para ver esa forma, continuar con la siguiente página.
 
---
 
## 📋 Palabras clave
 
`JSP` · `JavaServer Pages` · `scriptlet` · `<% %>` · `<%= %>` · `expresión JSP` · `directiva` · `objetos implícitos` · `request.getAttribute` · `baseURL` · `getContextPath` · `código legado`
 
---
 
← [Ciclo de una petición web](Ciclo-de-una-peticion-web) · [🏠 Inicio](Home) · [¿Qué es un archivo JSP? (EL/JSTL) →](Archivos-JSP)