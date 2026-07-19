> 📦 **Proyecto:** `mini-crud-alumno-sql` (Tema 4 — Herencia + MySQL) — [⬇️ Descargar ZIP](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/mini-crud-alumno-sql/mini-crud-alumno-sql.zip) · [☁️ Abrir en Codespace](https://github.com/codespaces/new?repo=eliizquierdo/material_programacion_avanzada2026&devcontainer_path=.devcontainer/mini-crud-alumno-sql/devcontainer.json)

La capa Vista es responsable de la **Presentación de la información** y de la **Interacción con el usuario**, enviando peticiones al **AlumnoControladorServlet**.

Ahora en vez de **persona-form.jsp**, **persona-editar.jsp** y **persona-lista.jsp** vamos a tener analogamente **alumno-form.jsp**, **alumno-editar.jsp** y **alumno-lista.jsp**

## 1. Página de Inicio: index.jsp

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema4-bd-herencia/indexAlumnos.png" alt="indexAlumnos" width="500">            
</p>


Esta página es la puerta de entrada, mostrando las opciones principales.

| Elemento | Propósito | URL Generada |
|----------|-----------|--------------|
| Directiva @page | Configura la codificación a UTF-8 y el lenguaje a Java. | N/A |
| baseURL | Usa `<% String baseURL = request.getContextPath(); %>` para construir rutas relativas seguras. | `/mini-crud-alumno-sql` (Ejemplo) |
| Botón "Agregar Alumnos" | Muestra el formulario vacío para dar de alta un alumno. | `alumno?action=agregar` |
| Botón "Listar Alumno" | Muestra la tabla con todos los alumnos. | `alumno?action=listar` (o `/alumno` por defecto) |

🔑 **Clave de la Vista:** Se usa `href="alumno?action=..."` para invocar al **AlumnoControladorServlet** y delegarle la lógica de navegación o datos.

#### Veamos el código:

```jsp
<%@ page contentType="text/html; charset=UTF-8" %> <% String baseURL =
request.getContextPath(); %>
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <title>CRUD con herencia</title>
    <link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
  </head>
  <body>
    <div class="form-container">
      <h1>Bienvenidos al CRUD de alumnos</h1>

      <a class="btn" href="<%= baseURL %>/alumno?action=agregar"
        >Agregar Alumnos</a
      >
      <a class="btn" href="<%= baseURL %>/alumno?action=listar"
        >Listar Alumno</a
      >
    </div>
  </body>
</html>
```
## 2. Página Agregar Alumno: alumno-form.jsp

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema4-bd-herencia/agregarAlumno.png" alt="agregarAlumno" width="500">            
</p>


Esta página presenta el formulario para crear un nuevo alumno.

### Flujo de Llegada

El **AlumnoControladorServlet** recibe `action=agregar` (GET) y hace forward a esta vista.

### 📝 Formulario y Envío

| Componente | Código Clave | Propósito |
|------------|--------------|-----------|
| Acción del Formulario | `<form action="<%= baseURL %>/alumno" method="post">` | POST al AlumnoControladorServlet. Esto dispara el `doPost()`. |
| Campo Oculto | `<input type="hidden" name="action" value="agregar">` | Le dice al `doPost()` del Servlet que debe ejecutar el método `agregar()`. |
| Campos de Entrada | `name="nombre"` y `name="telefono"` | Capturan los datos del nuevo alumno. El campo `codigo` no existe, ya que es autoincremental en la BD (a diferencia del ejemplo Persona). |
| Botón Guardar | `<button type="submit">Guardar</button>` | Envía la petición POST. El Servlet procesa el alta y aplica el PRG. |
| Botón Volver | `<a href="<%= baseURL %>/alumno">Volver</a>` | Hace un GET simple a `/alumno` para volver al listado. |

#### Veamos el código:

```jsp
<%@ page contentType="text/html; charset=UTF-8" %> <% String baseURL =
request.getContextPath(); %>
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <title>Agregar Alumno</title>
    <link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
  </head>
  <body>
    <div class="form-container">
      <h1>Agregar Alumno</h1>

      <!-- POST al Servlet con action=agregar -->
      <form action="<%= baseURL %>/alumno" method="post">
        <input type="hidden" name="action" value="agregar" />

        <!-- el ID lo asigna la BD (AUTO_INCREMENT) -->

        <label>Nombre</label>
        <input type="text" name="nombre" required />

        <label>Teléfono</label>
        <input type="text" name="telefono" required />

        <button class="btn" type="submit">Guardar</button>
        <a class="btn btn-secondary" href="<%= baseURL %>/alumno">Volver</a>
      </form>
    </div>
  </body>
</html>
```
## 3. Página Listado de Alumnos: alumno-lista.jsp

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema4-bd-herencia/listaAlumnos.png" alt="listaAlumnos" width="800">            
</p>

Esta es la vista central que muestra los datos y las acciones de manipulación.

### Flujo de Datos

1. El Servlet recupera la lista: `List<AlumnoVO> listaAlumnos = dao.listarAlumnos();`
2. Guarda la lista en la solicitud: `request.setAttribute("alumnos", listaAlumnos);`
3. El JSP recupera la lista: `<% List<AlumnoVO> listaAlumnos = (List<AlumnoVO>) request.getAttribute("alumnos"); %>`

### 📊 Iteración y Acciones

El cuerpo de la tabla (`<tbody>`) itera sobre `listaAlumnos` usando código Java embebido:

```java
// Ejemplo del código JSP para iterar
<% if (listaAlumnos != null && !listaAlumnos.isEmpty()) { 
    for (AlumnoVO a : listaAlumnos) { %>
    <tr>
        <td><%= a.getCodigo() %></td>
        <td><%= a.getNombre() %></td>
        <td><%= a.getTelefono() %></td>
        <td class="actions">
            <a href="<%= baseURL %>/alumno?action=editar&id=<%= a.getCodigo() %>">Editar</a>
            <a href="<%= baseURL %>/alumno?action=eliminar&id=<%= a.getCodigo() %>" onclick="...">Eliminar</a>
        </td>
    </tr>
<% } } %>
```

| Acción | Tipo de Petición | Parámetros Clave | Flujo |
|--------|------------------|------------------|-------|
| Editar | GET | `action=editar&id=8` | Invoca a `doGet()` para que ejecute `mostrarEditar()`, buscando el alumno 8. |
| Eliminar | GET | `action=eliminar&id=8` | **Diseño Único:** Invoca a `doGet()` para que ejecute `eliminar()`. Luego aplica PRG. |
| Agregar Alumno | GET | `action=agregar` | Vuelve a llamar al Servlet para mostrar `alumno-form.jsp`. |

#### Veamos el código:
```jsp
<%@ page contentType="text/html; charset=UTF-8" %> <%@ page import="java.util.*,
modelo.vo.AlumnoVO" %> <% String baseURL = request.getContextPath();
List<AlumnoVO>
  lista = (List<AlumnoVO
    >) request.getAttribute("alumnos"); %>
    <!DOCTYPE html>
    <html lang="es">
      <head>
        <meta charset="UTF-8" />
        <title>Listado de Alumnos</title>
        <link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
      </head>
      <body>
        <div class="page-container">
          <h1>Listado de Alumnos</h1>

          <div class="table-wrap">
            <table class="table">
              <thead>
                <tr>
                  <th>Código</th>
                  <th>Nombre</th>
                  <th>Teléfono</th>
                  <th>Acciones</th>
                </tr>
              </thead>
              <tbody>
                <% if (lista != null && !lista.isEmpty()) { 
                  for (AlumnoVO a :lista) { %>
                <tr>
                  <td><%= a.getCodigo() %></td>
                  <td><%= a.getNombre() %></td>
                  <td><%= a.getTelefono() %></td>
                  <td class="actions">
                    <a
                      class="btn btn-edit"
                      href="<%= baseURL %>/alumno?action=editar&id=<%= a.getCodigo() %>"
                      >Editar</a
                    >
                    <a
                      class="btn btn-danger"
                      href="<%= baseURL %>/alumno?action=eliminar&id=<%= a.getCodigo() %>"
                      onclick="return confirm('¿Eliminar alumno?');"
                      >Eliminar</a
                    >
                  </td>
                </tr>
                <% } } else { %>
                <tr>
                  <td colspan="4">No hay alumnos cargados.</td>
                </tr>
                <% } %>
              </tbody>
            </table>
          </div>

          <a class="btn" href="<%= baseURL %>/alumno?action=agregar"
            >Agregar Alumno</a
          >
        </div>
      </body>
    </html></AlumnoVO
  ></AlumnoVO
>
```

## 4. Página Editar Alumno: alumno-editar.jsp

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema4-bd-herencia/editarAlumno.png" alt="editarAlumno" width="500">            
</p>


Esta nueva vista es crucial y es donde se ven los datos cargados previamente.

### Flujo de Llegada

1. El usuario selecciona **Editar** en `alumno-lista.jsp`.
2. El Servlet recibe `action=editar&id=X`.
3. El método `mostrarEditar()` busca el `AlumnoVO` y lo guarda como atributo: `request.setAttribute("alumno", alumnoEncontrado);`.
4. El Servlet hace forward a `alumno-editar.jsp`.

### ⚙️ Carga de Datos y Envío

- **Carga de datos:** El JSP usa EL (Expression Language) o scriptlets para precargar los valores en los campos de entrada:
  ```jsp
  <input type="text" name="nombre" value="<%= alumno.getNombre() %>">
  ```

- **Acción Oculta:** La acción del formulario se cambia a:
  ```jsp
  <input type="hidden" name="action" value="actualizar">
  ```

- **Campo codigo:** Es obligatorio y debe ser editable para saber qué registro modificar, pero a menudo se marca como `readonly` o `disabled` para que el usuario no lo altere.
  ```jsp
  <input type="number" name="codigo" value="<%= alumno.getCodigo() %>" readonly>
  ```

- **Botón Actualizar:** Dispara el POST con `action=actualizar`. El Servlet ejecuta `actualizar()`, que aplica la lógica de UPDATE y luego aplica el PRG.

```jsp
<%@ page contentType="text/html; charset=UTF-8" %> <%@ page
import="modelo.vo.AlumnoVO" %> <% String baseURL = request.getContextPath();
AlumnoVO alumno = (AlumnoVO) request.getAttribute("alumno"); %>
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <title>Editar Alumno</title>
    <link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
  </head>
  <body>
    <div class="form-container">
      <h1>Editar Alumno</h1>

      <% if (alumno == null) { %>
      <div class="alert danger">No se encontró el alumno a editar.</div>
      <a class="btn btn-secondary" href="<%= baseURL %>/alumno">Volver</a>
      <% } else { %>
      <!-- POST al Servlet con action=actualizar -->
      <form action="<%= baseURL %>/alumno" method="post">
        <input type="hidden" name="action" value="actualizar" />

        <label>codigo</label>
        <input
          type="number"
          name="codigo"
          value="<%= alumno.getCodigo() %>"
          readonly
        />

        <label>Nombre</label>
        <input
          type="text"
          name="nombre"
          value="<%= alumno.getNombre() %>"
          required
        />

        <label>Teléfono</label>
        <input
          type="text"
          name="telefono"
          value="<%= alumno.getTelefono() %>"
          required
        />

        <button class="btn" type="submit">Actualizar</button>
        <a class="btn btn-secondary" href="<%= baseURL %>/alumno">Volver</a>
      </form>
      <% } %>
    </div>
  </body>
</html>
```
---

Ahora que la capa Vista está clara, podemos proceder a analizar cómo el **AlumnoControladorServlet** gestiona estas peticiones (que ya hicimos en la respuesta anterior, pero enfocaremos los cambios clave si fuera necesario).

### Continuemos con el [Resumen](Resumen-BD-Herencia)

---

## 📋 Palabras clave

`alumno-form.jsp` · `alumno-lista.jsp` · `alumno-editar.jsp` · `Vista MVC` · `JSP` · `teléfono` · `AlumnoVO` · `baseURL` · `precarga de datos` · `JSTL` · `EL` · `tabla` · `formulario`

---

🧠 **[Autoevaluación — Herencia en Java y BD](auto-tema4)**

---

← [AlumnoControladorServlet](Clase-AlumnoControladorServlet) · [🏠 Inicio](Home) · [Resumen Tema 4 →](Resumen-BD-Herencia)
