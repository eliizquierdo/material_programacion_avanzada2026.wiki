## Control de Unicidad del Código (Clave Primaria en Memoria)

Antes de integrar una Base de Datos (BD) real, donde el motor impondrá la restricción de Clave Primaria (PK), debemos implementar la validación de unicidad en nuestra capa de control (Servlet). Esto asegura una mejor experiencia de usuario, evitando que los errores de la BD se muestren directamente.

Luego de los cambios que haremos, cuando se inserte un codigo que ya existe el error se mostrará de la siguiente manera:

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema2-mvc/CodigoRepetidoPersona.png" alt="Control de unicidad de codigo" width="400">            
</p>

Usaremos el método `dao.obtenerXCodigo(codigo)` de nuestro DAO en memoria para verificar si el código ya existe.

## 1. 👨‍💻 Cambios en el Controlador (PersonaControladorServlet.java)

El cambio principal se realiza en el método `agregar()`. Necesitamos modificar su firma para que pueda manejar el forward (`throws ServletException`) y aplicar la lógica de validación y respuesta de error.

### Lógica Aplicada en agregar()

**Validar Existencia:** Se llama al DAO para buscar si el código ya está en uso.

**Manejo de Error (Duplicado):**

- Si `personaExistente != null`, el código está duplicado.
- Usamos `request.setAttribute("error", ...)` para almacenar el mensaje.
- Usamos `request.setAttribute("persona", ...)` para guardar los datos ya ingresados (código y nombre) y que no se pierdan al recargar la página.
- Usamos `request.getRequestDispatcher(...).forward()` para devolver el flujo de control al formulario sin cambiar la URL.

**Inserción/PRG:** Solo si el código es único, procedemos a la inserción y aplicamos el patrón PRG.

```java
// Modificamos la firma para incluir ServletException
private void agregar(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException { // Se necesita ServletException para usar forward

        PersonaVO personaParaFormulario = null;
        int codigo = 0;
        String nombre = request.getParameter("nombre");

        // 1. Obtener y validar el código
        codigo = Integer.parseInt(request.getParameter("codigo"));
        personaParaFormulario = new PersonaVO(codigo, nombre.trim());

        // 2. 🛑 VERIFICACIÓN DE UNICIDAD USANDO EL DAO 🛑
        PersonaVO personaExistente = dao.obtenerXCodigo(codigo);

        if (personaExistente != null) {
            // Error: Código duplicado
            request.setAttribute("error",
                    "Error: El código " + codigo + " ya está registrado. Ingrese uno diferente.");
            request.setAttribute("persona", personaParaFormulario); // Mantener datos

            // Usar FORWARD para volver al formulario y mostrar el error/datos
            request.getRequestDispatcher("/vista/persona-form.jsp").forward(request, response);
            return; // Detener la ejecución
        }

        // 3. Si es único (personaExistente == null), agregar
        dao.agregar(personaParaFormulario);

        // 4. PRG (Redirección al listado)
        response.sendRedirect(request.getContextPath() + "/persona");

    }

```

## 2. 📦 Introducción a JSTL y Cambios en el pom.xml

Para que el JSP pueda leer los atributos ("error" y "persona") que inyectamos en el request y aplicar lógica condicional (if), necesitamos utilizar la biblioteca JSTL.

### ¿Qué es JSTL?

JSTL (JavaServer Pages Standard Tag Library) es un conjunto de etiquetas personalizadas que permiten al desarrollador de la vista (el JSP) realizar tareas comunes como iteraciones, condicionales y acceso a datos, sin tener que escribir código Java (`<% ... %>`).

- Permite separar la lógica del negocio (en el Servlet) de la lógica de la presentación (en el JSP).
- Se utiliza junto con EL (Expression Language, el: `${ ... }`) para acceder a los datos.

### 2.1. Adición de la Dependencia JSTL en pom.xml

Para usar JSTL, debes asegurarte de que las dependencias estén declaradas en tu archivo `pom.xml`:

```xml
<dependencies>
    <dependency>
        <groupId>jakarta.servlet.jsp.jstl</groupId>
        <artifactId>jakarta.servlet.jsp.jstl-api</artifactId>
        <version>3.0.0</version>
    </dependency>
    <dependency>
        <groupId>org.glassfish.web</groupId>
        <artifactId>jakarta.servlet.jsp.jstl</artifactId>
        <version>3.0.1</version>
    </dependency>
</dependencies>
```

## 3. 🎨 Cambios en la Vista (persona-form.jsp)

El JSP debe hacer tres cosas:

1. Declarar el uso de JSTL.
2. Usar JSTL y EL para mostrar condicionalmente el error.
3. Usar EL para precargar los valores de los campos.

### 3.1. Código persona-form.jsp Modificado

```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8" />
    <title>Agregar Persona</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css" />
</head>
<body>
    <div class="form-container">
        <h1>Agregar Persona</h1>

        <c:if test="${requestScope.error != null}">
            <div
                style="
                    color: red;
                    border: 1px solid red;
                    padding: 10px;
                    margin-bottom: 15px;
                    background-color: #ffe8e8;
                "
            >
                <strong>Error:</strong> ${requestScope.error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/persona" method="post">
            <input type="hidden" name="action" value="agregar" />

            <label>Código</label>
            <input
              type="number"
              name="codigo"
              required
              value="${requestScope.persona.codigo}"
            />

            <label>Nombre</label>
            <input
              type="text"
              name="nombre"
              required
              value="${requestScope.persona.nombre}"
            />

            <button class="btn" type="submit">Guardar</button>
            
              class="btn btn-secondary"
              href="${pageContext.request.contextPath}/persona"
              >Volver</a
            >
        </form>
    </div>
</body>
</html>
```

---

Con estos cambios, tu aplicación está lista para manejar la unicidad del código de manera robusta y con una separación clara de responsabilidades (MVC).

Veamos una comparativa [aquí:](Comparativa-persona-form)

---

## 📋 Palabras clave

`JSTL` · `c:forEach` · `c:if` · `c:out` · `taglib` · `Expression Language` · `EL` · `scriptlet` · `unicidad de código` · `persona-form.jsp` · `MVC` · `vista robusta`

---

🧠 **[Autoevaluación — Mini-CRUD con MVC](auto-tema2)**

---

← [VISTA: Listar Personas (Fase 2)](Vista-Listar-Personas-Fase2) · [🏠 Inicio](Home) · [Comparativa persona-form.jsp →](Comparativa-persona-form)
