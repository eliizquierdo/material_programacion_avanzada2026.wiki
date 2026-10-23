# Anexo: Fechas en el Mini-CRUD — del formulario a MySQL y de vuelta

Cuando una entidad tiene un atributo de tipo fecha, ese dato atraviesa todas las capas de la aplicación y en cada una se representa con un tipo distinto. En este anexo seguimos el recorrido completo de la **fecha de nacimiento** de una persona: desde que se elige en el formulario hasta que se guarda en MySQL (ida) y desde que se lee de la tabla hasta que se muestra en el listado (vuelta).

---

## Un dato, cuatro tipos

| Capa | Archivo | Tipo de la fecha | Ejemplo |
|---|---|---|---|
| Vista (formulario) | `persona-form.jsp` | texto que envía el navegador | `"2008-05-14"` |
| Controlador | `PersonaControladorServlet` | `String` → `LocalDate` | `LocalDate.parse("2008-05-14")` |
| Modelo (VO) | `PersonaVO` | `java.time.LocalDate` | `2008-05-14` |
| Modelo (DAO / JDBC) | `PersonaDAO` | `java.sql.Date` | `Date.valueOf(...)` |
| Base de datos | tabla `personas` | `DATE` | `2008-05-14` |

```
IDA (agregar)

formulario   --  String "2008-05-14"  -->  Servlet
Servlet      --  LocalDate.parse()    -->  PersonaVO (LocalDate)
PersonaDAO   --  Date.valueOf()       -->  PreparedStatement (java.sql.Date)
MySQL        guarda el valor en una columna DATE


VUELTA (listar)

MySQL        columna DATE             -->  ResultSet (java.sql.Date)
PersonaDAO   --  toLocalDate()        -->  PersonaVO (LocalDate)
JSP          --  EL                   -->  texto en la tabla
```

### ¿Por qué `LocalDate` en el VO y no `java.sql.Date`?

  * `java.sql.Date` pertenece a JDBC. Si el VO lo usara, el modelo quedaría atado a la base de datos.
  * `LocalDate` (paquete `java.time`) representa una fecha sin hora, que es exactamente lo que es una fecha de nacimiento.
  * La conversión entre los dos tipos se hace solo en el DAO, que es la única clase que habla con la base.

---

## Paso 0: la columna en la tabla

Agregamos a la tabla `personas` una columna de tipo `DATE`:

```sql
ALTER TABLE personas ADD fechaNacimiento DATE;
```

Las filas que ya existían quedan con `fechaNacimiento` en `NULL`. Más adelante vemos cómo tener en cuenta ese caso al listar.

---

## Recorrido de ida: agregar una persona

### 1. Vista: el campo `input type="date"`

```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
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

      <form action="${pageContext.request.contextPath}/persona" method="post">
        <input type="hidden" name="action" value="agregar" />

        <label>Código</label>
        <input type="number" name="codigo" required />

        <label>Nombre</label>
        <input type="text" name="nombre" required />

        <label>Fecha de nacimiento</label>
        <input type="date" name="fechaNacimiento" required />

        <button class="btn" type="submit">Guardar</button>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/persona">Volver</a>
      </form>
    </div>
  </body>
</html>
```

El navegador muestra un calendario y la fecha en el formato local (por ejemplo `14/05/2008`), pero **siempre envía el valor en formato ISO `yyyy-MM-dd`**: `fechaNacimiento=2008-05-14`.

> **¿Qué es el formato ISO?** Es la forma de escribir fechas que define la norma internacional **ISO 8601**: año con cuatro dígitos, mes con dos y día con dos, en ese orden y separados por guiones (`2008-05-14`). Se usa para intercambiar fechas entre sistemas porque no tiene ambigüedad: `05/06/2008` puede leerse como 5 de junio o como 6 de mayo según el país, mientras que `2008-06-05` solo tiene una lectura. Es el formato que usan el navegador al enviar un `input type="date"`, `LocalDate` en Java y el tipo `DATE` en MySQL, y por eso el dato puede pasar de una capa a otra sin indicar un formato.

Para que el campo tenga el mismo tamaño que los demás, en `styles.css` se agrega `input[type="date"]` al selector de los inputs:

```css
input[type="text"],
input[type="number"],
input[type="date"],
select {
  height: 44px;
  font-size: 16px;
  padding: 0 10px;
  border: 1px solid #cfd3d7;
  border-radius: 8px;
  box-sizing: border-box;
}
```

### 2. Controlador: de `String` a `LocalDate`

`request.getParameter()` siempre devuelve un `String`. Como el formato que llega es ISO, `LocalDate.parse()` lo convierte directamente, sin necesidad de indicar un formato.

```java
import java.time.LocalDate;
```

```java
private void agregar(HttpServletRequest request, HttpServletResponse response)
        throws IOException {
    int codigo = Integer.parseInt(request.getParameter("codigo"));
    String nombre = request.getParameter("nombre");
    LocalDate fechaNacimiento = LocalDate.parse(request.getParameter("fechaNacimiento"));

    dao.agregar(new PersonaVO(codigo, nombre.trim(), fechaNacimiento));

    // PRG → volver a listar
    response.sendRedirect(request.getContextPath() + "/persona");
}
```

### 3. Modelo: el atributo en `PersonaVO`

```java
package modelo.vo;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class PersonaVO {
    private int codigo;
    private String nombre;
    private LocalDate fechaNacimiento;

    public PersonaVO() {
    }

    public PersonaVO(int codigo, String nombre, LocalDate fechaNacimiento) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.fechaNacimiento = fechaNacimiento;
    }

    public int getCodigo() {
        return codigo;
    }

    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public LocalDate getFechaNacimiento() {
        return fechaNacimiento;
    }

    public void setFechaNacimiento(LocalDate fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }

    // Fecha lista para mostrar en la vista (dd/MM/yyyy)
    public String getFechaNacimientoTexto() {
        if (fechaNacimiento == null) {
            return "";
        }
        return fechaNacimiento.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
    }

    @Override
    public String toString() {
        return "PersonaVO{codigo=" + codigo
                + ", nombre=" + nombre
                + ", fechaNacimiento=" + fechaNacimiento + "}";
    }
}
```

El método `getFechaNacimientoTexto()` se explica en el recorrido de vuelta.

### 4. DAO: de `LocalDate` a `java.sql.Date`

`PreparedStatement.setDate()` recibe un `java.sql.Date`, no un `LocalDate`. La conversión se hace con `java.sql.Date.valueOf()`.

```java
public String agregar(PersonaVO p) {
    // FASE 1: Definir la sentencia SQL
    String sql = "INSERT INTO personas(codigo, nombre, fechaNacimiento) VALUES (?, ?, ?)";
    String mensaje = "Error al agregar persona.";

    // FASES 2 y 3: conexión y PreparedStatement en try-with-resources
    try (Connection con = Conexion.obtener();
         PreparedStatement ps = con.prepareStatement(sql)) {

        // FASE 3: Asignar parámetros
        ps.setInt(1, p.getCodigo());
        ps.setString(2, p.getNombre());
        ps.setDate(3, java.sql.Date.valueOf(p.getFechaNacimiento()));

        // FASE 4: Ejecutar (INSERT no tiene FASE 5)
        int filasAfectadas = ps.executeUpdate();
        if (filasAfectadas > 0) {
            mensaje = "Persona agregada.";
        }
    } catch (SQLException e) {
        System.err.println("Error al agregar persona: " + e.getMessage());
        e.printStackTrace();
    }
    return mensaje;
}
```

Hay que verificar que la sentencia tenga **un `?` por cada columna** nombrada en el `INSERT`. Tres columnas, tres signos de pregunta.

---

## Recorrido de vuelta: listar las personas

### 1. DAO: de `java.sql.Date` a `LocalDate`

`ResultSet.getDate()` devuelve un `java.sql.Date`, que se convierte con `toLocalDate()`.

Si la columna está en `NULL` (por ejemplo, en las filas cargadas antes de agregar la columna), `getDate()` devuelve `null` y llamar a `toLocalDate()` provoca un `NullPointerException`. Por eso controlamos ese caso antes de convertir.

```java
public ArrayList<PersonaVO> getLista() {
    ArrayList<PersonaVO> lista = new ArrayList<>();

    // FASE 1: Definir la sentencia SQL
    String sql = "SELECT codigo, nombre, fechaNacimiento FROM personas";

    // FASES 2, 3 y 4: conexión, PreparedStatement y ejecución en try-with-resources
    try (Connection con = Conexion.obtener();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        // FASE 5: Leer el ResultSet
        while (rs.next()) {
            java.sql.Date fecha = rs.getDate("fechaNacimiento");

            LocalDate fechaNacimiento = null;
            if (fecha != null) {
                fechaNacimiento = fecha.toLocalDate();
            }

            lista.add(new PersonaVO(
                    rs.getInt("codigo"),
                    rs.getString("nombre"),
                    fechaNacimiento));
        }
    } catch (SQLException e) {
        System.err.println("Error al listar personas: " + e.getMessage());
        e.printStackTrace();
    }
    return lista;
}
```

En `PersonaDAO` se agrega el import:

```java
import java.time.LocalDate;
```

### 2. Vista: mostrar la fecha en el listado

Con EL, `${p.fechaNacimiento}` llama a `getFechaNacimiento()` y muestra el `LocalDate` en formato ISO: `2008-05-14`.

Para mostrarla como `14/05/2008`, no sirve `<fmt:formatDate>` de JSTL, porque solo trabaja con `java.util.Date` y no con `LocalDate`. La solución que usamos es el método `getFechaNacimientoTexto()` del VO, que devuelve la fecha ya formateada. EL lo encuentra por convención de nombres: `${p.fechaNacimientoTexto}` llama a `getFechaNacimientoTexto()`, aunque no exista un atributo con ese nombre.

```jsp
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
  <head>
    <meta charset="UTF-8" />
    <title>Listado de Personas</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css" />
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
              <th>Fecha de nacimiento</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty personas}">
                <c:forEach var="p" items="${personas}">
                  <tr>
                    <td>${p.codigo}</td>
                    <td>${p.nombre}</td>
                    <td>${p.fechaNacimientoTexto}</td>
                    <td class="actions">
                      <button disabled class="btn-disabled" title="Funcionalidad no disponible">
                        Editar
                      </button>
                      <button disabled class="btn-disabled" title="Funcionalidad no disponible">
                        Eliminar
                      </button>
                    </td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr>
                  <td colspan="4" style="text-align: center; color: #6b7280">
                    No hay personas registradas
                  </td>
                </tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>

      <div class="section-gap">
        <a class="btn" href="${pageContext.request.contextPath}/persona?action=agregar">
          Agregar Persona
        </a>
      </div>
    </div>
  </body>
</html>
```

---

## Al editar: precargar la fecha en el formulario

El `input type="date"` solo acepta en `value` el formato ISO `yyyy-MM-dd`. Por eso, para precargarlo usamos `${persona.fechaNacimiento}` (que da `2008-05-14`) y **no** `${persona.fechaNacimientoTexto}` (que da `14/05/2008` y deja el campo vacío).

```jsp
<label>Fecha de nacimiento</label>
<input type="date" name="fechaNacimiento" value="${persona.fechaNacimiento}" required />
```

---

## Resumen de conversiones

| Dónde | De | A | Cómo |
|---|---|---|---|
| Servlet | `String` | `LocalDate` | `LocalDate.parse(texto)` |
| DAO (`INSERT`) | `LocalDate` | `java.sql.Date` | `java.sql.Date.valueOf(fecha)` |
| DAO (`SELECT`) | `java.sql.Date` | `LocalDate` | `rs.getDate("columna").toLocalDate()` |
| VO → vista (mostrar) | `LocalDate` | `String` `dd/MM/yyyy` | `fecha.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"))` |
| VO → vista (precargar) | `LocalDate` | `String` `yyyy-MM-dd` | `${persona.fechaNacimiento}` |

---

## Errores frecuentes

| Síntoma | Causa | Solución |
|---|---|---|
| Error de compilación en `ps.setDate(3, p.getFechaNacimiento())` | `setDate` espera un `java.sql.Date` y recibe un `LocalDate` | Convertir con `java.sql.Date.valueOf(...)` |
| Error de compilación en `new PersonaVO(..., rs.getDate("fechaNacimiento"))` | El constructor espera un `LocalDate` y recibe un `java.sql.Date` | Convertir con `.toLocalDate()` |
| Al agregar no se guarda nada y el navegador no muestra error | Una `SQLException` capturada en el `catch` del DAO. Por ejemplo, el `INSERT` tiene menos `?` que columnas (*Parameter index out of range*) | Revisar la consola de Tomcat: ahí se imprime el error. Verificar un `?` por columna |
| El listado muestra un error 500 con `NullPointerException` | Filas con `fechaNacimiento` en `NULL` y `toLocalDate()` aplicado sobre `null` | Controlar que `rs.getDate(...)` no sea `null` antes de convertir |
| *Unknown column 'fechaNacimiento'* en la consola | El nombre de la columna en el SQL no coincide con el de la tabla | Usar exactamente el nombre definido en MySQL |
| Al editar, el campo de fecha aparece vacío | El `value` tiene formato `dd/MM/yyyy` | Precargar con el formato ISO: `${persona.fechaNacimiento}` |

Los errores que se capturan en el `catch` del DAO **no llegan al navegador**: el método termina, el servlet hace el redirect y la página vuelve al listado como si todo hubiera salido bien. Ante cualquier comportamiento inesperado, el primer lugar donde mirar es la consola de Tomcat.
