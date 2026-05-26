# 🧠 Autoevaluación — Ciclo de una petición web

Respondé cada pregunta antes de ver la respuesta.

---

### Pregunta 1
¿Qué tipo de petición HTTP genera el navegador cuando el usuario escribe una URL y presiona Enter?

- A) POST
- B) PUT
- C) GET
- D) DELETE

<details>
<summary>Ver respuesta</summary>

✅ **C) GET**

💡 Navegar a una URL o hacer clic en un enlace genera un GET. El POST se genera al enviar un formulario con `method="post"`. Los GETs son para pedir/mostrar datos.
</details>

---

### Pregunta 2
¿Cuál es el rol de Tomcat en el ciclo de una petición web?

- A) Escribir el código HTML que ve el usuario
- B) Almacenar los datos en la base de datos
- C) Recibir el request HTTP, encontrar el Servlet correspondiente y coordinar la generación de la respuesta
- D) Compilar el código Java del desarrollador

<details>
<summary>Ver respuesta</summary>

✅ **C) Recibir el request HTTP, encontrar el Servlet correspondiente y coordinar la generación de la respuesta**

💡 Tomcat es el "contenedor de Servlets". Recibe la petición del navegador, busca qué Servlet maneja esa URL (via `@WebServlet`), lo ejecuta y devuelve la respuesta al cliente.
</details>

---

### Pregunta 3
¿Cómo sabe Tomcat qué Servlet debe manejar una URL determinada?

- A) Lee el nombre del archivo `.java` y lo compara con la URL
- B) Usa la anotación `@WebServlet` o la configuración en `web.xml`
- C) Busca el Servlet cuya clase tenga el mismo nombre que la URL
- D) El desarrollador lo indica dentro del archivo JSP

<details>
<summary>Ver respuesta</summary>

✅ **B) Usa la anotación `@WebServlet` o la configuración en `web.xml`**

💡 La anotación `@WebServlet("/personas")` registra el Servlet para que Tomcat lo llame cuando llegue una petición a `/personas`. Es el "mapa" que conecta URLs con código Java.
</details>

---

### Pregunta 4
En el flujo Servlet → JSP, ¿qué hace el método `forward()`?

- A) Envía una respuesta HTTP 302 y le pide al navegador que haga una nueva petición
- B) Transfiere el control internamente al JSP sin que el navegador haga una nueva petición
- C) Guarda los datos en la base de datos antes de mostrar la vista
- D) Cierra la conexión del usuario con el servidor

<details>
<summary>Ver respuesta</summary>

✅ **B) Transfiere el control internamente al JSP sin que el navegador haga una nueva petición**

💡 Con `forward`, el Servlet pasa los datos al JSP internamente (misma petición HTTP). La URL en el navegador no cambia y los atributos del request se conservan.
</details>

---

### Pregunta 5
¿Cuándo se ejecuta el método `doGet()` de un Servlet?

- A) Solo cuando el usuario inicia sesión
- B) Cuando llega una petición HTTP con método GET a la URL registrada en `@WebServlet`
- C) Cuando se despliega la aplicación en Tomcat
- D) Cuando se llama al método `init()` del Servlet

<details>
<summary>Ver respuesta</summary>

✅ **B) Cuando llega una petición HTTP con método GET a la URL registrada en `@WebServlet`**

💡 Tomcat llama a `doGet()` para peticiones GET y a `doPost()` para peticiones POST. El método correcto se ejecuta automáticamente según el tipo de petición recibida.
</details>

---

### Pregunta 6
¿Cuál es la diferencia entre `forward` y `redirect`?

- A) `forward` es más lento porque hace dos peticiones HTTP; `redirect` hace una sola
- B) `forward` transfiere el control internamente (misma petición, URL no cambia); `redirect` hace que el navegador haga una nueva petición (URL cambia)
- C) `forward` solo funciona con GET; `redirect` solo funciona con POST
- D) No hay diferencia funcional, solo de sintaxis

<details>
<summary>Ver respuesta</summary>

✅ **B) `forward` transfiere el control internamente (misma petición, URL no cambia); `redirect` hace que el navegador haga una nueva petición (URL cambia)**

💡 Con `forward` hay 1 petición HTTP y la URL queda igual. Con `redirect` hay 2 peticiones (el servidor responde con 302 y el navegador hace otra petición GET a la nueva URL).
</details>

---

### Pregunta 7
¿Qué hace el JSP en el ciclo de una petición web?

- A) Accede a la base de datos y devuelve los datos al Servlet
- B) Genera el HTML dinámico combinando datos Java con plantillas HTML y lo envía al navegador
- C) Recibe la petición HTTP antes que el Servlet
- D) Registra las URLs que deben ser manejadas por Tomcat

<details>
<summary>Ver respuesta</summary>

✅ **B) Genera el HTML dinámico combinando datos Java con plantillas HTML y lo envía al navegador**

💡 El JSP es la Vista en MVC. Recibe datos del Servlet (via `request.setAttribute`) y genera el HTML final que el navegador muestra al usuario.
</details>

---

🏠 [Volver al índice](Home)


---

← [Volver a Ciclo de una petición web](S3.1.2b-Ciclo-de-una-peticion-web) · [🏠 Inicio](Home)
