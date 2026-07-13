# Patrón PRG (Post / Redirect / Get)

El patrón **PRG** resuelve un problema muy común al trabajar con formularios: el doble envío accidental al recargar la página.

---

## ¿Cuál es el problema?

Cuando el usuario envía un formulario con `POST` y la respuesta es una página HTML directa, el navegador guarda ese POST en su historial.

```
Usuario envía formulario → POST /personas → Servlet inserta en BD → muestra lista (HTML)
                                                                        ↑
                           Si el usuario recarga acá, el navegador vuelve a enviar el POST
                           → ¡se insertan los mismos datos dos veces!
```

### Ejemplo de lo que puede pasar

1. El alumno carga el formulario y hace clic en "Guardar"
2. La página tarda en cargar y el alumno presiona F5
3. El navegador pregunta: *"¿Reenviar el formulario?"*
4. Si dice que sí → el dato se guarda **dos veces** en la base de datos

---

## La solución: PRG

En lugar de responder al POST con HTML directamente, el Servlet **redirige** al cliente hacia una URL GET.

```
POST /personas → Servlet inserta en BD → redirect → GET /personas → lista HTML
                                              ↑
                     El navegador guarda esta URL GET en su historial.
                     Si el usuario recarga → solo repite el GET (listar), no el POST.
```

### Flujo completo

```
  Formulario           Servlet                        Navegador
  ──────────           ───────                        ─────────
  POST /personas  →    doPost()
                         inserta en BD
                         sendRedirect("/personas")  →  GET /personas
                                                         doGet()
                                                           lista personas
                                                           muestra HTML ✅
```

---

## Cómo se implementa en el Servlet

```java
@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");

    // 1. Leer los datos del formulario
    Persona p = new Persona();
    p.setNombre(req.getParameter("nombre").trim());
    p.setApellido(req.getParameter("apellido").trim());
    p.setEmail(req.getParameter("email").trim());
    p.setEdad(Integer.parseInt(req.getParameter("edad")));

    try {
        // 2. Guardar en la base de datos
        dao.insertar(p);

        // 3. PRG: redirigir al GET en lugar de responder HTML directamente
        //    sendRedirect es diferente a forward:
        //    - forward: el Servlet hace el trabajo internamente (misma request)
        //    - sendRedirect: el navegador hace una NUEVA request GET
        resp.sendRedirect(req.getContextPath() + "/personas");

    } catch (SQLException e) {
        throw new ServletException("Error de base de datos: " + e.getMessage(), e);
    }
}
```

---

## forward vs sendRedirect

| | `forward()` | `sendRedirect()` |
|---|---|---|
| ¿Quién genera la respuesta? | Otro recurso interno (JSP) | El navegador hace un nuevo GET |
| ¿La URL cambia en el navegador? | No | Sí |
| ¿Se conservan los atributos? | Sí (`setAttribute`) | No (nueva request) |
| ¿Cuándo usarlo? | Para mostrar vistas (lista, formulario) | Después de un POST (PRG) |

```java
// Usar forward para mostrar una vista:
req.getRequestDispatcher("/WEB-INF/vistas/lista.jsp").forward(req, resp);

// Usar sendRedirect después de insertar/actualizar/eliminar:
resp.sendRedirect(req.getContextPath() + "/personas");
```

---

## Los tres casos que usan PRG en el Mini-CRUD

```java
// Después de insertar:
dao.insertar(p);
resp.sendRedirect(req.getContextPath() + "/personas");

// Después de actualizar:
dao.actualizar(p);
resp.sendRedirect(req.getContextPath() + "/personas");

// Después de eliminar (en el GET):
dao.eliminar(idEliminar);
resp.sendRedirect(req.getContextPath() + "/personas");
```

> 📌 La regla es simple: **toda operación que modifica datos** (insertar, actualizar, eliminar) termina con un `sendRedirect`, nunca con un `forward`.

---

## Resumen visual

```
¿Estoy MOSTRANDO datos?   →  usa forward()       → el JSP genera el HTML
¿Estoy MODIFICANDO datos? →  usa sendRedirect()   → PRG, evita doble envío
```

---

## 📋 Palabras clave

`PRG` · `Post-Redirect-Get` · `doble envío` · `sendRedirect` · `forward` · `F5` · `historial del navegador` · `302` · `doPost` · `doGet` · `INSERT` · `UPDATE` · `DELETE`

---

🧠 **[Autoevaluación — Patrón PRG](auto-prg)**


---

← [HTTP Sessions](HTTP-Sessions) · [🏠 Inicio](Home) · [¿Qué es el MVC? →](Que-es-el-MVC)
