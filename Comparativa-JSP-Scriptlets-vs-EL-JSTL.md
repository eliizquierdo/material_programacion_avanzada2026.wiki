mparativa jsp scriptlets vs el jstl · MD
## Comparativa: Scriptlets vs Expression Language + JSTL
 
Esta página compara las dos formas de escribir JSP: la forma **tradicional con scriptlets** y la forma **moderna con EL y JSTL**. El objetivo es entender qué cambia, y por qué el enfoque actual es preferido.
 
---
 
## Tabla comparativa general
 
| | **Scriptlets** | **EL + JSTL** |
| :--- | :--- | :--- |
| **Época de uso** | JSP 1.x (años 2000) | JSP 2.x en adelante (actual) |
| **Lenguaje en el JSP** | Java embebido en HTML | Solo etiquetas y expresiones `${}` |
| **Legibilidad** | Baja cuando hay lógica | Alta — se parece más a HTML puro |
| **Requiere importar clases** | Sí (`<%@ page import="..." %>`) | No |
| **Null safety** | Manual (hay que validar) | Automática (`${null}` no rompe la página) |
| **Recomendado hoy** | No | Sí |
 
---
 
## Comparativa por caso de uso
 
### Mostrar un valor simple
 
| | Scriptlet | EL |
| :--- | :--- | :--- |
| **Código** | `<%= persona.getNombre() %>` | `${persona.nombre}` |
| **Qué hace** | Llama al getter explícitamente | Usa convención JavaBeans automáticamente |
| **Si el objeto es null** | `NullPointerException` | No muestra nada (sin error) |
 
---
 
### Obtener la ruta base de la aplicación
 
| | Scriptlet | EL |
| :--- | :--- | :--- |
| **Código** | `<%= request.getContextPath() %>` | `${pageContext.request.contextPath}` |
| **Setup necesario** | Ninguno (o guardar en variable) | Ninguno |
 
---
 
### Mostrar una lista de datos
 
**Con scriptlets:**
```jsp
<%
List<PersonaVO> lista = (List<PersonaVO>) request.getAttribute("personas");
if (lista != null && !lista.isEmpty()) {
    for (PersonaVO p : lista) {
%>
    <tr>
        <td><%= p.getCodigo() %></td>
        <td><%= p.getNombre() %></td>
    </tr>
<%
    }
} else {
%>
    <tr><td colspan="2">No hay datos</td></tr>
<% } %>
```
 
**Con EL + JSTL:**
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
    <tr><td colspan="2">No hay datos</td></tr>
</c:if>
```
 
**Diferencia clave:** en la versión con EL/JSTL no hay ni una línea de Java. La lógica de iteración y condición está en etiquetas que el diseñador de la vista puede leer sin conocer Java.
 
---
 
### Formulario con campo precargado
 
**Con scriptlets:**
```jsp
<input type="text" name="nombre" value="<%= persona.getNombre() %>" />
```
 
**Con EL:**
```jsp
<input type="text" name="nombre" value="${persona.nombre}" />
```
 
---
 
### Condicional simple
 
**Con scriptlets:**
```jsp
<% if (persona != null) { %>
    <p>Nombre: <%= persona.getNombre() %></p>
<% } %>
```
 
**Con JSTL:**
```jsp
<c:if test="${not empty persona}">
    <p>Nombre: ${persona.nombre}</p>
</c:if>
```
 
---
 
## ¿Por qué la diferencia importa?
 
Los dos enfoques **producen el mismo HTML final** en el navegador. La diferencia está en cómo se escribe y mantiene el JSP:
 
**Scriptlets** mezclan Java con HTML, lo que genera archivos difíciles de leer cuando la lógica crece. Además, el código Java en el JSP no se puede probar de forma aislada y requiere que quien edita la vista entienda Java.
 
**EL + JSTL** mantiene el JSP cerca del HTML. La vista se puede leer, modificar y depurar sin tocar código Java. La lógica de negocio permanece en el controlador, y el JSP solo se ocupa de mostrar datos.
 
---
 
## ¿Qué encontrar en código existente?
 
En proyectos antiguos, en tutoriales de internet y en ejemplos de libros anteriores al año 2010 es habitual encontrar scriptlets. También aparecen en documentación no actualizada de algunos frameworks. Si se trabaja con ese código, lo recomendable es **reescribirlo con EL/JSTL** antes que mantenerlo con scriptlets.
 
---
 
## Resumen rápido
 
| Situación | Usar |
| :--- | :--- |
| Proyecto nuevo | **EL + JSTL** |
| Código legado a mantener | Reescribir a **EL + JSTL** si es posible |
| Encontrar ejemplos en internet con `<%= %>` | Saber leerlos, pero no copiarlos directamente |
 
---
 
## 📋 Palabras clave
 
`JSP` · `scriptlet` · `<% %>` · `<%= %>` · `Expression Language` · `EL` · `${variable}` · `JSTL` · `c:if` · `c:forEach` · `comparativa` · `código legado` · `buenas prácticas` · `Vista MVC`
 
---
 
← [¿Qué es un archivo JSP? (EL/JSTL)](Archivos-JSP) · [🏠 Inicio](Home) · [¿Qué es un Servlet? →](Servlet)