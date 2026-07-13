# Comparativa de `persona-form.jsp`: De Simple a Robusto

El nuevo formulario (`persona-form.jsp`) incorpora JSTL y Expression Language (EL) para manejar dinámicamente los mensajes de error y precargar los datos, eliminando la necesidad de código Java (`scriptlets`) dentro de la vista.

## Tabla Comparativa

| Aspecto | Versión Antigua (Solo Captura) | Versión Nueva (Con Validación y JSTL) | Explicación del Cambio |
|---------|-------------------------------|---------------------------------------|------------------------|
| **Declaración JSTL** | No existe. | `<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>` | Obligatorio para usar etiquetas condicionales como `<c:if>` y acceder a los datos de forma limpia. |
| **Ruta Base (CSS/Form)** | `<% String baseURL = request.getContextPath(); %>` y luego `<%= baseURL %>` | Se elimina el scriptlet y se usa `${pageContext.request.contextPath}` | Se sustituye el código Java (`scriptlet`) por la Expression Language (EL), manteniendo el código del JSP limpio y enfocado en la presentación. |
| **Manejo de Errores** | No existe. Si falla el `agregar`, el usuario ve un error 500 de Tomcat. | Se usa `<c:if test="${requestScope.error != null}">` para mostrar el mensaje. | El Servlet ahora usa `forward` y establece el atributo `"error"`. JSTL se encarga de mostrarlo solo si existe. |
| **Campo `Código`** | `<input type="number" name="codigo" required />` | `<input type="number" name="codigo" required value="${requestScope.persona.codigo}" />` | Se añade el atributo `value="${...}"`. Esto es vital para la usabilidad, ya que mantiene el dato ingresado por el usuario visible si el servidor detecta un error (por ejemplo, código duplicado). |
| **Campo `Nombre`** | `<input type="text" name="nombre" required />` | `<input type="text" name="nombre" required value="${requestScope.persona.nombre}" />` | Misma razón que el código. Asegura que el usuario no pierda el `nombre` si tiene que corregir el código. |

## 🔍 Resumen de la Evolución

El cambio principal no es solo añadir líneas de código, sino migrar a un paradigma de programación web más limpio y robusto (MVC).

### 1. Separación de Responsabilidades

| Capa | Versión Antigua | Versión Nueva |
|------|----------------|---------------|
| **Controlador (Servlet)** | Simplemente lee datos y llama al DAO. | Valida datos (unicidad, formato) y, en caso de error, informa a la vista mediante atributos de request. |
| **Vista (JSP)** | Usaba scriptlets (`<% ... %>`) para tareas simples como obtener la ruta base. | Se libera de código Java, usando JSTL/EL para toda la lógica de presentación (mostrar el error condicional, precargar campos). |

### 2. Experiencia del Usuario (UX)

**Antes:** Un error de código duplicado o formato lleva a una página de error 500 del servidor. Flujo roto.

**Ahora:** Un error de validación devuelve al usuario al mismo formulario, el error aparece en un recuadro rojo, y los datos que ingresó no se han borrado. Flujo controlado.

---

Este enfoque garantiza que el control de la aplicación esté siempre en manos del Servlet, que decide si los datos son aptos para la persistencia o si necesitan ser corregidos por el usuario.

---

## 📋 Palabras clave

`persona-form.jsp` · `JSTL` · `c:if` · `EL` · `Expression Language` · `requestScope` · `validación` · `código duplicado` · `unicidad` · `formulario robusto` · `precarga de datos` · `error 500` · `MVC`

---

🧠 **[Autoevaluación — Mini-CRUD con MVC](auto-tema2)**

---

← [JSTL: unicidad de código](Uso-de-JSTL) · [🏠 Inicio](Home) · [Introducción: BD + Web →](Introduccion-Conexion-BD)
