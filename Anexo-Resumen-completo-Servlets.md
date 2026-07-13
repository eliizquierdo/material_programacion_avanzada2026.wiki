# Servlets - Resumen Completo

## Estructura básica de un Servlet

### 1. Declaración y anotaciones

```java
@WebServlet("/ruta")
public class MiServlet extends HttpServlet {
    // código del servlet
}
```

**Elementos clave:**
- `@WebServlet("/persona")`: Define la URL que atiende el servlet
- `extends HttpServlet`: Hereda funcionalidades HTTP básicas
- Sin `@WebServlet` necesitas configurar en `web.xml`

### 2. Métodos principales

```java
@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    // Manejar peticiones GET
}

@Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    // Manejar peticiones POST
}
```

**¿Cuándo usar cada uno?**
- **doGet**: Mostrar datos, formularios, navegación
- **doPost**: Procesar formularios, crear/actualizar/eliminar datos

## Objetos fundamentales

### HttpServletRequest
```java
// Obtener parámetros
String action = request.getParameter("action");
String nombre = request.getParameter("nombre");
int codigo = Integer.parseInt(request.getParameter("codigo"));

// Configurar encoding
request.setCharacterEncoding("UTF-8");

// Manejar atributos
request.setAttribute("personas", listaPersonas);
Object obj = request.getAttribute("persona");

// Información de la app
String contextPath = request.getContextPath();
```

### HttpServletResponse
El objeto `response` permite al servlet controlar la respuesta HTTP que se envía de vuelta al navegador.

#### Redirecciones (sendRedirect)
```java
response.sendRedirect(request.getContextPath() + "/persona");
```

**¿Qué hace exactamente?**
- Envía al navegador un **código de estado HTTP 302** (redirección temporal)
- El navegador recibe la respuesta y **automáticamente hace una nueva petición** a la URL especificada
- Es una **nueva petición HTTP completa** - la URL en el navegador cambia
- Se **pierden** todos los atributos del request anterior
- **Usado en PRG**: después de procesar un POST, redirigir a un GET

**Cuándo usar:**
- Después de operaciones POST (crear, actualizar, eliminar)
- Cuando quieres que la URL del navegador cambie
- Para evitar reenvío de formularios

#### Headers HTTP
```java
response.setContentType("text/html");
response.setCharacterEncoding("UTF-8");
```

**¿Para qué sirven?**
- `setContentType()`: Le dice al navegador qué tipo de contenido está recibiendo
- `setCharacterEncoding()`: Define la codificación de caracteres (importante para acentos y ñ)
- Se configuran **antes** de escribir contenido en la respuesta
- Generalmente no los usamos mucho porque los JSP los manejan automáticamente

### RequestDispatcher
El `RequestDispatcher` permite transferir el control a otro recurso **dentro de la misma aplicación**.

#### Forward a JSP
```java
request.getRequestDispatcher("/vista/persona-lista.jsp")
        .forward(request, response);
```

**¿Qué hace exactamente?**
- **No** envía respuesta al navegador todavía
- Transfiere el control **internamente** al JSP especificado
- El JSP genera el HTML y lo envía al navegador
- La URL del navegador **NO cambia** (sigue mostrando la URL del servlet)
- Los **atributos del request se mantienen** (por eso funcionan los `request.setAttribute()`)
- Es **más rápido** que redirect porque no hay nueva petición HTTP

**Cuándo usar:**
- Para mostrar vistas después de operaciones GET
- Cuando necesitas pasar datos del servlet al JSP
- Cuando NO quieres que cambie la URL del navegador

## Diferencia clave: Forward vs Redirect

| Aspecto | Forward | Redirect |
|---------|---------|----------|
| **Peticiones HTTP** | 1 petición | 2 peticiones |
| **URL del navegador** | No cambia | Cambia |
| **Atributos del request** | Se mantienen | Se pierden |
| **Velocidad** | Más rápido | Más lento |
| **Alcance** | Solo dentro de la app | Puede ir a cualquier URL |
| **Uso típico** | Mostrar vistas (GET) | Después de procesar (POST) |

## Ejemplo práctico en nuestro proyecto:

```java
// POST: Agregar persona
private void agregar(HttpServletRequest request, HttpServletResponse response) {
    // 1. Procesar datos
    dao.agregar(new PersonaVO(codigo, nombre));
    
    // 2. REDIRECT (PRG) - nueva petición
    response.sendRedirect(request.getContextPath() + "/persona");
}

// GET: Mostrar lista
private void listar(HttpServletRequest request, HttpServletResponse response) {
    // 1. Preparar datos
    request.setAttribute("personas", dao.getLista());
    
    // 2. FORWARD - misma petición
    request.getRequestDispatcher("/vista/persona-lista.jsp")
            .forward(request, response);
}
```

## Patrones extraídos del proyecto

### 1. Estructura de switch por action

```java
String action = request.getParameter("action");
if (action == null) action = "";

switch (action) {
    case "agregar":
        // lógica agregar
        break;
    case "editar":
        // lógica editar
        break;
    case "eliminar":
        // lógica eliminar
        break;
    default:
        // acción por defecto (listar)
        break;
}
```

### 2. Patrón PRG (Post-Redirect-Get)

```java
// POST: Procesar datos
private void agregar(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
    // 1. Obtener datos del formulario
    int codigo = Integer.parseInt(request.getParameter("codigo"));
    String nombre = request.getParameter("nombre");
    
    // 2. Procesar (guardar en DAO)
    dao.agregar(new PersonaVO(codigo, nombre));
    
    // 3. Redirect (evitar reenvío)
    response.sendRedirect(request.getContextPath() + "/persona");
}
```

### 3. Forward para mostrar vistas

```java
// GET: Mostrar datos
private void listar(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    // 1. Obtener datos del modelo
    request.setAttribute("personas", dao.getLista());
    
    // 2. Forward a la vista
    request.getRequestDispatcher("/vista/persona-lista.jsp")
            .forward(request, response);
}
```

### 4. Cargar datos para edición

```java
private void cargarEditar(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    int codigo = Integer.parseInt(request.getParameter("codigo"));
    PersonaVO persona = dao.obtenerXCodigo(codigo);
    
    if (persona != null) {
        request.setAttribute("persona", persona);
        request.getRequestDispatcher("/vista/persona-editar.jsp")
                .forward(request, response);
    } else {
        response.sendRedirect(request.getContextPath() + "/persona");
    }
}
```

## Operaciones CRUD en Servlets

### Create (Crear)
```java
// GET: Mostrar formulario vacío
case "agregar":
    request.getRequestDispatcher("/vista/persona-form.jsp")
            .forward(request, response);
    break;

// POST: Procesar creación
private void agregar(HttpServletRequest request, HttpServletResponse response) {
    // obtener datos → crear objeto → guardar → redirect
}
```

### Read (Leer)
```java
// GET: Mostrar lista
private void listar(HttpServletRequest request, HttpServletResponse response) {
    request.setAttribute("personas", dao.getLista());
    request.getRequestDispatcher("/vista/persona-lista.jsp").forward(request, response);
}
```

### Update (Actualizar)
```java
// GET: Cargar datos para editar
case "cargarEditar":
    cargarEditar(request, response);
    break;

// POST: Procesar actualización
private void editar(HttpServletRequest request, HttpServletResponse response) {
    // obtener datos → actualizar objeto → guardar → redirect
}
```

### Delete (Eliminar)
```java
// POST: Procesar eliminación
private void eliminar(HttpServletRequest request, HttpServletResponse response) {
    int codigo = Integer.parseInt(request.getParameter("codigo"));
    dao.eliminar(codigo);
    response.sendRedirect(request.getContextPath() + "/persona");
}
```

## Mejores prácticas aplicadas

### 1. Manejo de caracteres especiales
```java
request.setCharacterEncoding("UTF-8");
```

### 2. Validación de parámetros
```java
String action = request.getParameter("action");
if (action == null) {
    response.sendRedirect(request.getContextPath() + "/persona");
    return;
}
```

### 3. Métodos auxiliares privados
```java
private void agregar(HttpServletRequest request, HttpServletResponse response) { }
private void editar(HttpServletRequest request, HttpServletResponse response) { }
private void eliminar(HttpServletRequest request, HttpServletResponse response) { }
private void listar(HttpServletRequest request, HttpServletResponse response) { }
```

### 4. Separación de responsabilidades
- **Servlet**: Solo controla el flujo y coordina
- **DAO**: Se encarga de la persistencia
- **JSP**: Solo se encarga de la presentación

### 5. URLs relativas robustas
```java
response.sendRedirect(request.getContextPath() + "/persona");
```

## Forward vs Redirect

### Forward (interno)
```java
request.getRequestDispatcher("/vista/persona-lista.jsp")
        .forward(request, response);
```
- **Cuándo**: Para mostrar vistas después de GET
- **Características**: Mantiene atributos del request, URL no cambia
- **Uso**: Pasar datos del servlet al JSP

### Redirect (externo)
```java
response.sendRedirect(request.getContextPath() + "/persona");
```
- **Cuándo**: Después de operaciones POST (PRG)
- **Características**: Nueva petición HTTP, URL cambia
- **Uso**: Evitar reenvío de formularios

## Flujo completo en el proyecto MVC

El diagrama muestra cómo fluye una petición completa en tu aplicación. Te lo explico paso a paso con un ejemplo concreto:

### Ejemplo: Usuario hace clic en "Agregar Persona"

**Paso 1: Navegador → HTTP Request → Servlet**
```
Usuario hace clic en: <a href="/persona?action=agregar">Agregar Persona</a>
↓
Navegador envía: GET /persona?action=agregar
↓  
Llega al: PersonaControladorServlet.doGet()
```

**Paso 2: Servlet → DAO → Datos**
```java
// El servlet puede necesitar datos del modelo
switch (action) {
    case "listar":
        // Servlet pide datos al DAO
        List<PersonaVO> personas = dao.getLista();
        break;
}
```

**Paso 3: Servlet → JSP → HTML Response → Navegador**
```java
// Servlet prepara datos para la vista
request.setAttribute("personas", personas);

// Servlet transfiere control al JSP
request.getRequestDispatcher("/vista/persona-lista.jsp")
        .forward(request, response);
        
// JSP genera HTML y se envía al navegador
```

### Flujo detallado con ejemplos reales:

#### Caso 1: Mostrar lista (GET)

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema2-mvc/flujo1.png?raw=true" alt="Flujo del servlet 1" width="600">            
</p>

#### Caso 2: Agregar persona (POST + PRG)

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema2-mvc/flujo2.png?raw=true" alt="Flujo del servlet 2" width="600">            
</p>

### ¿Por qué es importante este flujo?

- **Separación clara**: Cada capa tiene su responsabilidad
- **Reutilización**: El mismo DAO sirve para múltiples operaciones
- **Mantenibilidad**: Cambiar la base de datos solo afecta al DAO
- **Consistencia**: Siempre termina mostrando una vista actualizada

---

## 📋 Palabras clave

`Servlet` · `HttpServlet` · `doGet` · `doPost` · `@WebServlet` · `HttpServletRequest` · `HttpServletResponse` · `forward` · `sendRedirect` · `PRG` · `CRUD` · `ciclo de vida` · `RequestDispatcher` · `setCharacterEncoding` · `MVC`

---

🧠 **[Autoevaluación — Servlets](auto-servlet)**

---

← [Instalación en Ubuntu](Anexo-Instalacion-Ubuntu) · [🏠 Inicio](Home) · [Patrón PRG (Anexo) →](Anexo-Patron-PRG)
