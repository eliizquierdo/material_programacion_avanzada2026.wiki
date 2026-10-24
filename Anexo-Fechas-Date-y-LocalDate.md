# Anexo: Fechas en Java Web — del formulario a MySQL y de vuelta

Cuando una entidad tiene un atributo de tipo fecha (por ejemplo, la **fecha de nacimiento** de una persona), ese dato atraviesa todas las capas de la aplicación y en cada una se representa con un tipo distinto. En este anexo vemos solo las líneas que intervienen en ese recorrido: desde el formulario hasta MySQL (ida) y desde MySQL hasta la vista (vuelta).

---

## Un dato, cuatro tipos

| Capa | Tipo de la fecha | Ejemplo |
|---|---|---|
| Formulario (HTML) | texto que envía el navegador | `"2008-05-14"` |
| Servlet | `String` → `LocalDate` | `LocalDate.parse("2008-05-14")` |
| VO | `java.time.LocalDate` | `2008-05-14` |
| DAO (JDBC) | `java.sql.Date` | `Date.valueOf(...)` |
| MySQL | `DATE` | `2008-05-14` |

```
IDA (agregar)

formulario   --  String "2008-05-14"  -->  Servlet
Servlet      --  LocalDate.parse()    -->  VO (LocalDate)
DAO          --  Date.valueOf()       -->  PreparedStatement (java.sql.Date)
MySQL        guarda el valor en una columna DATE


VUELTA (listar)

MySQL        columna DATE             -->  ResultSet (java.sql.Date)
DAO          --  toLocalDate()        -->  VO (LocalDate)
JSP          --  EL                   -->  texto en la página
```

### ¿Por qué `LocalDate` en el VO y no `java.sql.Date`?

  * `java.sql.Date` pertenece a JDBC. Si el VO lo usara, el modelo quedaría atado a la base de datos.
  * `LocalDate` (paquete `java.time`) representa una fecha sin hora, que es exactamente lo que es una fecha de nacimiento.
  * La conversión entre los dos tipos se hace solo en el DAO, que es la única clase que habla con la base.

---

## Paso 0: la columna en la tabla

```sql
ALTER TABLE personas ADD fechaNacimiento DATE;
```

Las filas que ya existían quedan con `fechaNacimiento` en `NULL`. Más adelante vemos cómo tener en cuenta ese caso al leer.

---

## Recorrido de ida: guardar la fecha

### 1. Formulario

```html
<label>Fecha de nacimiento</label>
<input type="date" name="fechaNacimiento" required />
```

El navegador muestra un calendario y la fecha en el formato local (por ejemplo `14/05/2008`), pero **siempre envía el valor en formato ISO `yyyy-MM-dd`**: `fechaNacimiento=2008-05-14`.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema3-bd/agregar-calendario.png?raw=true" alt="Formulario de alta: el campo de fecha muestra un calendario y la fecha en formato dd/mm/aaaa" width="600">
</p>

> **¿Qué es el formato ISO?** Es la forma de escribir fechas que define la norma internacional **ISO 8601**: año con cuatro dígitos, mes con dos y día con dos, en ese orden y separados por guiones (`2008-05-14`). Se usa para intercambiar fechas entre sistemas porque no tiene ambigüedad: `05/06/2008` puede leerse como 5 de junio o como 6 de mayo según el país, mientras que `2008-06-05` solo tiene una lectura. Es el formato que usan el navegador al enviar un `input type="date"`, `LocalDate` en Java y el tipo `DATE` en MySQL, y por eso el dato puede pasar de una capa a otra sin indicar un formato.

### 2. Servlet: de `String` a `LocalDate`

`request.getParameter()` siempre devuelve un `String`. Como llega en formato ISO, `LocalDate.parse()` lo convierte sin necesidad de indicar un formato.

```java
import java.time.LocalDate;
```

```java
LocalDate fechaNacimiento = LocalDate.parse(request.getParameter("fechaNacimiento"));
```

### 3. VO: el atributo

```java
import java.time.LocalDate;
```

```java
private LocalDate fechaNacimiento;

public LocalDate getFechaNacimiento() {
    return fechaNacimiento;
}

public void setFechaNacimiento(LocalDate fechaNacimiento) {
    this.fechaNacimiento = fechaNacimiento;
}
```

Si el VO tiene un constructor con parámetros, el parámetro de la fecha también es de tipo `LocalDate`.

### 4. DAO: de `LocalDate` a `java.sql.Date`

`PreparedStatement.setDate()` recibe un `java.sql.Date`, no un `LocalDate`. La conversión se hace con `java.sql.Date.valueOf()`.

```java
// FASE 1: Definir la sentencia SQL
String sql = "INSERT INTO personas(codigo, nombre, fechaNacimiento) VALUES (?, ?, ?)";
```

```java
// FASE 3: Asignar parámetros
ps.setDate(3, java.sql.Date.valueOf(p.getFechaNacimiento()));
```

Hay que verificar que la sentencia tenga **un `?` por cada columna** nombrada en el `INSERT`. Tres columnas, tres signos de pregunta.

---

## Recorrido de vuelta: leer y mostrar la fecha

### 1. DAO: de `java.sql.Date` a `LocalDate`

`ResultSet.getDate()` devuelve un `java.sql.Date`, que se convierte con `toLocalDate()`.

Si la columna está en `NULL`, `getDate()` devuelve `null` y llamar a `toLocalDate()` provoca un `NullPointerException`. Por eso controlamos ese caso antes de convertir.

```java
// FASE 5: Leer el ResultSet
java.sql.Date fecha = rs.getDate("fechaNacimiento");

LocalDate fechaNacimiento = null;
if (fecha != null) {
    fechaNacimiento = fecha.toLocalDate();
}
```

### 2. JSP: mostrar la fecha

Con EL, `${p.fechaNacimiento}` llama a `getFechaNacimiento()` y muestra la fecha en formato ISO: `2008-05-14`.

Para mostrarla como `14/05/2008` no sirve `<fmt:formatDate>` de JSTL, porque solo trabaja con `java.util.Date` y no con `LocalDate`. La solución que usamos es agregar al VO un método que devuelva la fecha ya formateada:

```java
import java.time.format.DateTimeFormatter;
```

```java
public String getFechaNacimientoTexto() {
    if (fechaNacimiento == null) {
        return "";
    }
    return fechaNacimiento.format(DateTimeFormatter.ofPattern("dd/MM/yyyy"));
}
```

EL lo encuentra por convención de nombres: `${p.fechaNacimientoTexto}` llama a `getFechaNacimientoTexto()`, aunque no exista un atributo con ese nombre.

```jsp
<td>${p.fechaNacimientoTexto}</td>
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte2-java-web/tema3-bd/lista-fecha.png?raw=true" alt="Listado de personas con la columna Fecha Nacimiento en formato dd/MM/yyyy" width="650">
</p>

### 3. JSP: precargar la fecha al editar

El `input type="date"` solo acepta en `value` el formato ISO. Por eso, para precargarlo usamos `${persona.fechaNacimiento}` (que da `2008-05-14`) y **no** `${persona.fechaNacimientoTexto}` (que da `14/05/2008` y deja el campo vacío).

```jsp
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
| Error 500 con `NullPointerException` al listar | Filas con la fecha en `NULL` y `toLocalDate()` aplicado sobre `null` | Controlar que `rs.getDate(...)` no sea `null` antes de convertir |
| *Unknown column 'fechaNacimiento'* en la consola | El nombre de la columna en el SQL no coincide con el de la tabla | Usar exactamente el nombre definido en MySQL |
| Al editar, el campo de fecha aparece vacío | El `value` tiene formato `dd/MM/yyyy` | Precargar con el formato ISO: `${persona.fechaNacimiento}` |

Los errores que se capturan en el `catch` del DAO **no llegan al navegador**: el método termina, el servlet hace el redirect y la página vuelve como si todo hubiera salido bien. Ante cualquier comportamiento inesperado, el primer lugar donde mirar es la consola de Tomcat.
