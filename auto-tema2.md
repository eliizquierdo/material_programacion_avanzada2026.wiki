# 🧠 Autoevaluación — Mini-CRUD con MVC

Respondé cada pregunta antes de ver la respuesta.

---

### Pregunta 1
¿Qué es un VO (Value Object) en el contexto del patrón MVC?

- A) Un Servlet que valida los datos del formulario
- B) Una clase Java que representa una entidad de datos con sus atributos y getters/setters
- C) Un archivo JSP que muestra los datos en una tabla
- D) Un método del DAO que obtiene un registro por código

<details>
<summary>Ver respuesta</summary>

✅ **B) Una clase Java que representa una entidad de datos con sus atributos y getters/setters**

💡 `PersonaVO` tiene atributos como `codigo` y `nombre`, con sus getters y setters. Es el "molde" que representa una fila de la tabla `personas`. VO es parte del Modelo en MVC.
</details>

---

### Pregunta 2
En el Mini-CRUD, ¿cómo pasa el Servlet la lista de personas al JSP?

- A) Escribe la lista directamente en el HTML de respuesta
- B) Guarda la lista con `request.setAttribute("personas", lista)` y hace `forward` al JSP
- C) Guarda la lista en la base de datos y el JSP la lee directamente
- D) Envía la lista como parámetro en la URL

<details>
<summary>Ver respuesta</summary>

✅ **B) Guarda la lista con `request.setAttribute("personas", lista)` y hace `forward` al JSP**

💡 `setAttribute` pone la lista "disponible" en el request. Con el `forward`, el JSP puede leerla con `${personas}` (EL) o con `request.getAttribute("personas")` (scriptlet).
</details>

---

### Pregunta 3
¿Para qué sirve JSTL `<c:forEach>`?

- A) Para crear una nueva conexión a la base de datos en cada iteración
- B) Para crear un bucle en el JSP que itera sobre una colección sin escribir scriptlets Java
- C) Para formatear fechas en el JSP
- D) Para importar clases Java en el JSP

<details>
<summary>Ver respuesta</summary>

✅ **B) Para crear un bucle en el JSP que itera sobre una colección sin escribir scriptlets Java**

💡 `<c:forEach var="p" items="${personas}">` es equivalente al `for (PersonaVO p : listaPersonas)` en Java, pero escrito en forma de etiqueta HTML, mucho más limpia en la vista.
</details>

---

### Pregunta 4
¿Por qué es importante la unicidad del código en el Mini-CRUD de personas?

- A) Porque MySQL requiere que todos los campos sean únicos
- B) Porque el código es la clave primaria que identifica unívocamente a cada persona en la tabla
- C) Por razones estéticas de diseño de la interfaz
- D) Porque los Servlets solo pueden manejar IDs únicos

<details>
<summary>Ver respuesta</summary>

✅ **B) Porque el código es la clave primaria que identifica unívocamente a cada persona en la tabla**

💡 La clave primaria (PK) garantiza que no haya dos personas con el mismo código. Intentar insertar un código duplicado genera un error de BD. Por eso hay que validar la unicidad antes o capturar la excepción.
</details>

---

### Pregunta 5
¿Cómo se aplica el patrón PRG en el flujo de agregar una persona?

- A) El Servlet lee los datos del formulario y hace `forward` a la lista JSP
- B) El JSP inserta los datos directamente en la BD y redirige al Servlet
- C) El `doPost` inserta la persona en la BD y luego hace `sendRedirect` al GET del listado
- D) El GET del Servlet hace el INSERT y el POST muestra la lista

<details>
<summary>Ver respuesta</summary>

✅ **C) El `doPost` inserta la persona en la BD y luego hace `sendRedirect` al GET del listado**

💡 PRG en el CRUD: POST recibe el formulario → DAO inserta en BD → `sendRedirect` al GET de listar → `doGet` obtiene la lista → `forward` a la vista. Evita la doble inserción al recargar.
</details>

---

### Pregunta 6
En el JSP de lista de personas, ¿qué hace la expresión `${p.nombre}`?

- A) Llama al método `getNombre()` del objeto `p` y muestra el resultado en el HTML
- B) Imprime literalmente el texto `p.nombre` en la pantalla
- C) Busca en la BD la persona con nombre igual al valor de `p`
- D) Crea una variable nueva llamada `nombre` en el Servlet

<details>
<summary>Ver respuesta</summary>

✅ **A) Llama al método `getNombre()` del objeto `p` y muestra el resultado en el HTML**

💡 Expression Language (EL) accede a las propiedades de los objetos llamando automáticamente a los getters. `${p.nombre}` es equivalente a `<%= p.getNombre() %>` pero más limpio.
</details>

---

### Pregunta 7
¿Cuál es la diferencia entre el formulario simple y el formulario robusto (`persona-form.jsp`) en el Mini-CRUD?

- A) El formulario robusto usa CSS; el simple no tiene estilos
- B) El formulario robusto puede usarse tanto para agregar como para editar, precargando datos cuando corresponde
- C) El formulario robusto se conecta directamente a la BD
- D) No hay diferencia funcional, solo estética

<details>
<summary>Ver respuesta</summary>

✅ **B) El formulario robusto puede usarse tanto para agregar como para editar, precargando datos cuando corresponde**

💡 Un formulario robusto verifica si hay un objeto `persona` en el request: si lo hay, precarga los campos (modo editar); si no lo hay, los deja vacíos (modo agregar). Un mismo JSP para dos funciones.
</details>

---

### Pregunta 8
¿Qué es JSTL y por qué se prefiere sobre los scriptlets en los JSP?

- A) JSTL es una base de datos Java; se prefiere porque es más rápida
- B) JSTL es una librería de etiquetas HTML estándar para JSP; se prefiere porque mantiene el JSP más limpio, sin mezclar código Java con HTML
- C) JSTL es el compilador de JSP; reemplaza a Tomcat en proyectos pequeños
- D) JSTL es un framework CSS para estilizar páginas JSP

<details>
<summary>Ver respuesta</summary>

✅ **B) JSTL es una librería de etiquetas HTML estándar para JSP; se prefiere porque mantiene el JSP más limpio, sin mezclar código Java con HTML**

💡 JSTL (JavaServer Pages Standard Tag Library) ofrece etiquetas como `<c:forEach>`, `<c:if>`, `<c:out>` que reemplazan los scriptlets `<% %>`. Resultado: vistas más legibles y mantenibles.
</details>

---

🏠 [Volver al índice](Home)


---

← [Volver a MINI-CRUD](S3.2.2‐0Ejemplo-de-proyecto-básico-con-MVC) · [🏠 Inicio](Home)
