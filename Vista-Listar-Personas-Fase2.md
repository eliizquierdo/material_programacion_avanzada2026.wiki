> 📦 **Proyecto:** `mini-crud1` (Fase 2) — [⬇️ Descargar ZIP](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/mini-crud1/mini-crud1.zip) · [☁️ Abrir en Codespace](https://github.com/codespaces/new?repo=eliizquierdo/material_programacion_avanzada2026&devcontainer_path=.devcontainer/mini-crud1/devcontainer.json)

# Vista Lista Personas - CRUD Completo

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema2-mvc/listar2.png?raw=true" alt="Listar Personas completo" width="500">            
</p>

Esta es la página que muestra **todas las personas registradas** en una tabla y permite realizar **todas las operaciones CRUD** desde una sola vista.

## Cambios principales respecto a la versión anterior:

### 1. Botones funcionales en lugar de deshabilitados

**Antes:**
```jsp
<!-- Botones deshabilitados -->
<button disabled class="btn-disabled">Editar</button>
<button disabled class="btn-disabled">Eliminar</button>
```

**Ahora:**
```jsp
<!-- Botones funcionales -->
<a class="btn btn-edit" href="...">Editar</a>
<form method="post">
  <button type="submit" class="btn btn-danger">Eliminar</button>
</form>
```

### 2. Implementación del botón Editar

```jsp
<a class="btn btn-edit" 
   href="${pageContext.request.contextPath}/persona?action=cargarEditar&codigo=${p.codigo}"
   >Editar
</a>
```

**¿Qué hace?**
- Genera un enlace GET hacia el controlador
- Envía `action=cargarEditar&codigo=...` para cargar los datos
- El controlador busca la persona y abre `persona-editar.jsp` precargado

### 3. Implementación del botón Eliminar

```jsp
<form action="${pageContext.request.contextPath}/persona?action=eliminar" method="post" style="display: inline;">
  <input type="hidden" name="codigo" value="${p.codigo}">
  <button type="submit" class="btn btn-danger"
          onclick="return confirm('¿Eliminar el registro ${p.nombre}?');">
    Eliminar
  </button>
</form>
```

**¿Qué hace?**
- Usa un **formulario POST** (no GET) para la eliminación
- Incluye el código como campo hidden
- Agrega confirmación JavaScript antes de enviar
- Envía `action=eliminar` al controlador

## Código completo del JSP:

```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Listado de Personas</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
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
      <c:if test="${not empty requestScope.personas}">
        <c:forEach var="p" items="${requestScope.personas}">
        <tr>
          <td>${p.codigo}</td>
          <td>${p.nombre}</td>
          <td class="actions">
            <!-- Botón Editar -->
            <a class="btn btn-edit" 
               href="${pageContext.request.contextPath}/persona?action=cargarEditar&codigo=${p.codigo}"
               >Editar
            </a>
            
            <!-- Botón Eliminar -->
            <form action="${pageContext.request.contextPath}/persona?action=eliminar" method="post" style="display: inline;">
              <input type="hidden" name="codigo" value="${p.codigo}">
              <button type="submit" class="btn btn-danger"
                      onclick="return confirm('¿Eliminar el registro ${p.nombre}?');">
                Eliminar
              </button>
            </form>
          </td>
        </tr>
        </c:forEach>
      </c:if>
      <c:if test="${empty requestScope.personas}">
        <tr>
          <td colspan="3" style="text-align: center; color: #6b7280;">
            No hay personas registradas
          </td>
        </tr>
      </c:if>
      </tbody>
    </table>
  </div>

  <div class="section-gap">
    <a class="btn" href="${pageContext.request.contextPath}/persona?action=agregar">Agregar Persona</a>
  </div>
</div>
</body>
</html>
```

## Características importantes:

### GET vs POST para las operaciones

- **Editar**: Usa **GET** porque solo carga datos (no modifica nada)
- **Eliminar**: Usa **POST** porque modifica el estado (elimina datos)
- **Agregar**: Usa **GET** para mostrar el formulario vacío

### Experiencia de usuario mejorada

- **Confirmación de eliminación**: JavaScript pregunta antes de eliminar
- **Nombres personalizados**: "¿Eliminar el registro Ana?" en lugar de genérico
- **Estilos diferenciados**: `btn-edit` (verde) y `btn-danger` (rojo)

### Arquitectura limpia

- **Formulario inline**: El botón eliminar está en su propio formulario
- **Campos hidden**: El código se envía sin mostrarlo al usuario
- **PRG compatible**: Todas las operaciones redirigen después de procesar
- **Sin código Java en la vista**: `<c:forEach>` y `<c:if>` reemplazan al `for` y al `if` que antes se escribían con scriptlets

## Flujo completo de operaciones:

```
Lista → [Agregar] → GET /persona?action=agregar → Formulario → POST → Lista
     ↓
     → [Editar] → GET /persona?action=cargarEditar&codigo=X → Formulario precargado → POST → Lista
     ↓  
     → [Eliminar] → POST /persona?action=eliminar → Confirmación → Eliminación → Lista
```

---

## 📋 Palabras clave

`persona-lista.jsp` · `tabla` · `editar` · `eliminar` · `confirm` · `GET` · `POST` · `action` · `formulario inline` · `campo hidden` · `PRG` · `c:forEach` · `c:if` · `Expression Language` · `EL` · `PersonaVO`

---

🧠 **[Autoevaluación — Mini-CRUD con MVC](auto-tema2)**

---

← [VISTA: Editar Persona](Vista-Editar-Persona) · [🏠 Inicio](Home) · [Validación de unicidad de código →](Validación-de-unicidad-de-código)
