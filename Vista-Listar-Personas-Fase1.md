> 📦 **Proyecto:** `mini-crud0` (Fase 1) — [⬇️ Descargar ZIP](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/mini-crud0/mini-crud0.zip) · [☁️ Abrir en Codespace](https://github.com/codespaces/new?repo=eliizquierdo/material_programacion_avanzada2026&devcontainer_path=.devcontainer/mini-crud0/devcontainer.json)

### 🌐 Página Listado de Personas: persona-lista.jsp

Esta página se muestra cuando el usuario selecciona "Listar Personas" en la pantalla principal o cuando el Servlet redirige al listado después de agregar/editar/eliminar.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema2-mvc/listar1.png?raw=true" alt="Listar Personas" width="500">            
</p>

#### 🔹 ¿Cómo llegamos aquí?

Recordemos que desde `index.jsp` teníamos el enlace:
```html
<a class="btn" href="persona?action=listar">Listar Personas</a>
```

Ese enlace invoca al Servlet `PersonaControladorServlet`, que:
1. Llama al DAO (`PersonaDAO`) para obtener la lista de personas registradas.
2. Guarda esa lista como un atributo de la request: 
   ```java
   request.setAttribute("personas", dao.getLista());
   ```
3. Hace forward a `/vista/persona-lista.jsp` para mostrar la tabla.

#### Analicemos el código:

```jsp
<%@ page contentType="text/html; charset=UTF-8" %> 
<%@ page import="java.util.List" %> 
<%@ page import="modelo.vo.PersonaVO" %> 
<% 
  String baseURL = request.getContextPath(); 
  List<PersonaVO>   listaPersonas = (List<PersonaVO>) request.getAttribute("personas"); 
%>
    <!DOCTYPE html>
    <html lang="es">
      <head>
        <meta charset="UTF-8" />
        <title>Listado de Personas</title>
        <link rel="stylesheet" href="<%= baseURL %>/css/styles.css" />
      </head>
      <body>
        <div class="page-container">
          <h1>Listado de Personas</h1>

          <div class="table-wrap">
            <table class="table">
              <thead>
                <tr>
                  <th>Código</th>
                  <th>Nombre</th>
                  <th>Acciones</th>
                </tr>
              </thead>
              <tbody>
                <% if (listaPersonas != null && !listaPersonas.isEmpty()) { for
                (PersonaVO p : listaPersonas) { %>
                <tr>
                  <td><%= p.getCodigo() %></td>
                  <td><%= p.getNombre() %></td>
                  <td class="actions">
                    <!-- Botón Editar deshabilitado -->
                    <button
                      disabled
                      class="btn-disabled"
                      title="Funcionalidad no disponible"
                    >
                      Editar
                    </button>

                    <!-- Botón Eliminar deshabilitado -->
                    <button
                      disabled
                      class="btn-disabled"
                      title="Funcionalidad no disponible"
                    >
                      Eliminar
                    </button>
                  </td>
                </tr>
                <% } } else { %>
                <tr>
                  <td colspan="3" style="text-align: center; color: #6b7280">
                    No hay personas registradas
                  </td>
                </tr>
                <% } %>
              </tbody>
            </table>
          </div>

          <div class="section-gap">
            <a class="btn" href="<%= baseURL %>/persona?action=agregar"
              >Agregar Persona</a
            >
          </div>
        </div>
      </body>
    </html></PersonaVO
  ></PersonaVO
>

```

#### 1) Directiva de página (configura la respuesta)

```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.vo.PersonaVO" %>
```

- Indicamos que el servidor enviará HTML en UTF‑8 (acentos correctos).
- Importamos `List` para manejar listas y `PersonaVO` porque vamos a iterar objetos PersonaVO.

#### 2) Variables de apoyo (contexto y datos)

```jsp
<%
  String baseURL = request.getContextPath();
  List<PersonaVO> personas = (List<PersonaVO>)request.getAttribute("personas");
%>
```

- Obtenemos la ruta base de la aplicación en `baseURL` (igual que en las otras vistas).
- Recuperamos la lista de personas que el Servlet envió como atributo llamado "personas".
- Esta lista será usada para llenar la tabla.

#### 3) Estructura HTML y cabecera

```html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Listado de Personas</title>
  <link rel="stylesheet" href="<%= baseURL %>/css/styles.css">
</head>
```

- Declaramos HTML5, idioma español y confirmamos UTF‑8 también en el HTML.
- Cargamos tu CSS para tener la tabla y botones con el estilo que ya definimos.

#### 4) Contenedor visual y título

```html
<div class="form-container">
    <h1>Listado de Personas</h1>
```

- Usamos `.form-container` como "tarjeta" envolvente (borde, sombra, padding).
- El `<h1>` fija el propósito de la pantalla.

#### 5) Tabla (cabecera)

```html
<table class="table">
    <thead>
      <tr>
        <th>Código</th>
        <th>Nombre</th>
        <th style="width:220px;">Acciones</th>
      </tr>
    </thead>
```

- La clase `.table` trae el estilo desde el CSS.
- Definimos los títulos de la tabla: Código, Nombre y Acciones.

#### 6) Cuerpo de la tabla (iteración de la lista)

```jsp
<tbody>
    <%
      if (listaPersonas != null && !listaPersonas.isEmpty()) {
        for (PersonaVO p : listaPersonas) {
    %>
      <tr>
        <td><%= p.getCodigo() %></td>
        <td><%= p.getNombre() %></td>
        <td>
          <!-- Editar (GET) -->
          <a class="btn" href="<%= baseURL %>/persona?action=cargarEditar&codigo=<%= p.getCodigo() %>">Editar</a>

          <!-- Eliminar (POST) -->
          <form action="<%= baseURL %>/persona?action=eliminar" method="post" style="display:inline;">
            <input type="hidden" name="codigo" value="<%= p.getCodigo() %>">
            <button class="btn btn-danger" type="submit"
                    onclick="return confirm('¿Eliminar el registro <%= p.getNombre() %>?');">
              Eliminar
            </button>
          </form>
        </td>
      </tr>
    <%
        }
      } else {
    %>
      <tr><td colspan="3">No hay personas registradas</td></tr>
    <%
      }
    %>
</tbody>
```

**Explicación:**

Si `listaPersonas` tiene elementos:
- Recorremos cada `PersonaVO` y creamos una fila.
- Mostramos código y nombre.
- En la columna Acciones:
  - **Editar** (GET): abre el formulario de edición precargado con `action=cargarEditar&codigo=...`
  - **Eliminar** (POST): envía el código al Servlet con `action=eliminar`. Incluye un `confirm()` para evitar borrados accidentales.

Si la lista está vacía: mostramos una fila con el mensaje correspondiente (ocupando 3 columnas).

#### 7) Enlace de navegación

```html
<!-- Abrir FORMULARIO DE ALTA -->
<a class="btn" href="<%= baseURL %>/persona?action=form">Agregar Persona</a>
```

- Abre el formulario de alta (vacío) mediante `action=form`.
- El Servlet hace forward a `/vista/formularioAgregar.jsp`.

#### 🔄 Resumen del flujo

1. El usuario pide listar personas.
2. El Servlet recupera la lista desde el modelo (`PersonaDAO`) y la envía a la vista.
3. `persona-lista.jsp` recibe esa lista y la muestra en una tabla HTML.
4. La tabla muestra Código, Nombre y las Acciones por fila:
   - **Editar** → `action=cargarEditar&codigo=...` (muestra formularioEditar.jsp con datos).
   - **Eliminar** → `action=eliminar` (POST) y vuelve al listado con PRG.
5. Si no hay registros, se indica que la lista está vacía.
6. El usuario puede volver a "Agregar Persona" con el botón al final.

Continuemos con [CONTROLADOR- PersonaControladorServlet](Controlador-PersonaControladorServlet)

---

## 📋 Palabras clave

`persona-lista.jsp` · `lista de personas` · `tabla HTML` · `scriptlet` · `for` · `PersonaVO` · `listarPersonas` · `eliminar` · `cargarEditar` · `confirm` · `PRG` · `acción`

---

🧠 **[Autoevaluación — Mini-CRUD con MVC](auto-tema2)**

---

← [VISTA: Agregar Persona](Vista-Agregar-Persona) · [🏠 Inicio](Home) · [PersonaControladorServlet →](Controlador-PersonaControladorServlet)
