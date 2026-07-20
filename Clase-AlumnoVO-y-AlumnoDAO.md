> 📦 **Proyecto:** `mini-crud-alumno-sql` (Tema 4 — Herencia + MySQL) — [⬇️ Descargar ZIP](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/mini-crud-alumno-sql/mini-crud-alumno-sql.zip) · [☁️ Abrir en Codespace](https://github.com/codespaces/new?repo=eliizquierdo/material_programacion_avanzada2026&devcontainer_path=.devcontainer/mini-crud-alumno-sql/devcontainer.json)

##  Índice
-[La clase `AlumnoVO`](#la-clase-alumnovo)

-[La clase `AlumnoDAO`](#la-clase-alumnodao)

  1. [Operaciones de Lectura: listarAlumnos() y obtenerAlumnoPorCodigo()](#operaciones-de-lectura-listaralumnos-y-obteneralumnoporcodigo)
  2. [Operaciones de inserción: agregarAlumnos()](#operaciones-de-insercion-agregaralumnos)
  3. [Actualizar Alumno](#actualizar-alumno)
  4. [Eliminar Alumno](#eliminar-alumno)
  
---
## La clase `AlumnoVO`<h2 id="la-clase-alumnovo"></h2>
La clase `AlumnoVO` extiende de `PersonaVO` y solo necesita los atributos específicos de un alumno,  
en este caso, teniendo en cuenta la BD, el **teléfono**.

```java
package modelo.vo;

public class AlumnoVO extends PersonaVO {
    private String telefono;
// ... otros constructores (completos y vacíos)

    // Constructor sin código (para INSERT - código autoincremental)
    public AlumnoVO(String nombre, String telefono) {
        super();
        this.setNombre(nombre); // Heredado de PersonaVO
        this.telefono = telefono;
    }

    // Getters y Setters
    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    // ... toString()
}
```
## La clase `AlumnoDAO`<h2 id="la-clase-alumnoDAO"></h2>
---
## 1.Operaciones de Lectura: listarAlumnos() y obtenerAlumnoPorCodigo() 🔍<h2 id="operaciones-de-lectura-listaralumnos-y-obteneralumnoporcodigo"></h2>

###  Concepto Clave: JOIN en la Sentencia SQL

Para obtener un `AlumnoVO` completo (con su nombre heredado de `personas` y su `telefono` de `alumnos`), se utiliza un **INNER JOIN** entre ambas tablas usando el campo `codigo` como vínculo.

**FASE: listarAlumnos()**

- **FASE 2: SQL** - Se define un INNER JOIN para obtener codigo, nombre (de personas) y telefono (de alumnos).
- **FASE 5: Leer** - Se recorre el ResultSet y se usa el Constructor Completo de AlumnoVO para crear los objetos.

###  Listar Alumnos

```java
package modelo.dao;

import modelo.conexion.Conexion;
import modelo.vo.AlumnoVO;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AlumnoDAO {

    // ============== LISTAR ALUMNOS ==============
    public List<AlumnoVO> listarAlumnos() {
        List<AlumnoVO> lista = new ArrayList<>();

        // FASE 2: Definir la sentencia SQL
        String sql = "SELECT p.codigo, p.nombre, a.telefono " +
                "FROM personas p " +
                "INNER JOIN alumnos a ON p.codigo = a.codigo";

        // FASES 1, 3 y 4: conexión, PreparedStatement y ejecución en try-with-resources
        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            // FASE 5: Leer el ResultSet
            while (rs.next()) {
                AlumnoVO alumno = new AlumnoVO(
                        rs.getInt("codigo"),
                        rs.getString("nombre"),
                        rs.getString("telefono"));
                lista.add(alumno);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar alumnos: " + e.getMessage());
            e.printStackTrace();
        }
        return lista;
    }
}
```

###  Obtener Alumno por Código

```java
    // ============== OBTENER ALUMNO POR CÓDIGO ==============
    public AlumnoVO obtenerAlumnoPorCodigo(int codigo) {

        // FASE 2: Definir la sentencia SQL
        String sql = "SELECT p.codigo, p.nombre, a.telefono " +
                "FROM personas p " +
                "INNER JOIN alumnos a ON p.codigo = a.codigo " +
                "WHERE p.codigo = ?";
        AlumnoVO alumno = null;

        try (Connection con = Conexion.obtener();
             PreparedStatement ps = con.prepareStatement(sql)) {

            // FASE 3: Asignar parámetros
            ps.setInt(1, codigo);

            // FASE 4 & 5: Ejecutar y leer resultado
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    alumno = new AlumnoVO(
                            rs.getInt("codigo"),
                            rs.getString("nombre"),
                            rs.getString("telefono"));
                }
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener alumno: " + e.getMessage());
            e.printStackTrace();
        }
        return alumno;
    }
```

---
## 2.Operaciones de inserción: agregarAlumnos() 💾<h2 id="operaciones-de-insercion-agregaralumnos"></h2>

### Versión 1: Inserción Directa con Código Manual

Esta es la forma más directa de agregar un alumno, que requiere insertar información en las tablas `personas` y `alumnos`. Asumimos que el código identificador del alumno se proporciona antes de llamar a este método.

###  Explicación: Doble Inserción Secuencial

El método sigue una secuencia de pasos para asegurar que ambas tablas (`personas` y `alumnos`) reciban el registro usando el mismo código.

| FASE                         | Descripción y Notas Clave                                                                                                               |
| ---------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| **Preparación**              | Se obtienen la `Connection` y se define el código (`alumno.getCodigo()`) que será usado para ambas inserciones.                         |
| **SQL**                      | Se definen las sentencias `INSERT`: una para `personas` (requiere código y nombre) y otra para `alumnos` (requiere código y teléfono).    |
| **Paso 1: Insertar Persona** | Se prepara y ejecuta la sentencia `INSERT` para la tabla `personas`, usando el código y el nombre del objeto `alumno`.                   |
| **Paso 2: Insertar Alumno**  | Se prepara y ejecuta la sentencia `INSERT` para la tabla `alumnos`, usando el mismo código que se usó en el paso anterior y el teléfono. |
| **Verificación**             | El método verifica que ambas ejecuciones hayan insertado exitosamente al menos una fila.                                                |

###  Código Java (Versión 1 - La Básica)

```java
// ============== 1. AGREGAR ALUMNO (VERSIÓN BÁSICA CON CÓDIGO MANUAL) ==============
/**
 * Agrega un Alumno insertando en las tablas 'personas' y 'alumnos' secuencialmente.
 * El código (ID) debe venir provisto en el AlumnoVO.
 */
public boolean agregarAlumno(AlumnoVO alumno) {

    boolean exito = false;
    int codigo = alumno.getCodigo();

    String sql1 = "INSERT INTO personas(codigo, nombre) VALUES (?, ?)";
    String sql2 = "INSERT INTO alumnos(codigo, telefono) VALUES (?, ?)";

    try (Connection con = Conexion.obtener();
         PreparedStatement ps1 = con.prepareStatement(sql1);
         PreparedStatement ps2 = con.prepareStatement(sql2)) {

        // FASE 1: Insertar en personas
        ps1.setInt(1, codigo);
        ps1.setString(2, alumno.getNombre());
        int filasPersona = ps1.executeUpdate();

        // FASE 2: Insertar en alumnos, usando el mismo código
        ps2.setInt(1, codigo);
        ps2.setString(2, alumno.getTelefono());
        int filasAlumno = ps2.executeUpdate();

        // Verificación
        if (filasPersona > 0 && filasAlumno > 0) {
            exito = true;
            System.out.println("Alumno agregado exitosamente con código: " + codigo);
        } else {
            System.out.println("Error: Alguna de las inserciones falló.");
        }
    } catch (SQLException e) {
        System.err.println("Error al agregar alumno: " + e.getMessage());
        e.printStackTrace();
    }
    return exito;
}
```

###  Versión 2: Con Transacción y Código Manual

###  Concepto Clave: Transacciones en JDBC

Una **transacción** es un conjunto de operaciones SQL que se ejecutan como una unidad atómica: **todas se completan exitosamente o ninguna se aplica**. Esto es fundamental cuando debemos insertar/actualizar datos en múltiples tablas relacionadas.

**¿Por qué usar transacciones?**

En nuestro caso, al agregar un alumno insertamos en dos tablas (`personas` y `alumnos`). Sin transacción, si la primera inserción tiene éxito pero la segunda falla, quedamos con datos inconsistentes: una persona sin ser alumno.

**Componentes clave de una transacción:**

| Método                       | Propósito                                                                                     |
| ---------------------------- | --------------------------------------------------------------------------------------------- |
| `con.setAutoCommit(false)`   | Desactiva el guardado automático. Los cambios quedan pendientes hasta llamar a `commit()`.   |
| `con.commit()`               | **Confirma** todos los cambios pendientes. Los hace permanentes en la base de datos.         |
| `con.rollback()`             | **Revierte** todos los cambios pendientes. Deshace las operaciones como si nunca ocurrieran. |
| `con.setAutoCommit(true)`    | Restaura el modo automático (importante hacerlo siempre en el `finally`).                    |

**Flujo de una transacción:**
1. Desactivar autocommit
2. Ejecutar todas las operaciones SQL
3. Si todo es exitoso → `commit()` (guardar cambios)
4. Si algo falla → `rollback()` (deshacer todo)
5. Restaurar autocommit en el `finally`

IMPORTANTE: Para profundizar, revisar el [anexo4](https://github.com/eliizquierdo/material_programacion_avanzada2026/wiki/Anexo-Transacciones)

```java
// ============== 2. AGREGAR ALUMNO (CON TRANSACCIÓN, CÓDIGO MANUAL) ==============
/**
 * Agrega un Alumno en dos tablas utilizando una transacción para garantizar
 * que ambas inserciones se completen o ninguna lo haga (Atomicidad).
 */
public boolean agregarAlumno(AlumnoVO alumno) {

    boolean exito = false;
    int codigo = alumno.getCodigo();

    String sql1 = "INSERT INTO personas(codigo, nombre) VALUES (?, ?)";
    String sql2 = "INSERT INTO alumnos(codigo, telefono) VALUES (?, ?)";

    try (Connection con = Conexion.obtener();
         PreparedStatement ps1 = con.prepareStatement(sql1);
         PreparedStatement ps2 = con.prepareStatement(sql2)) {

        // 1. INICIO DE LA TRANSACCIÓN: Desactivar el guardado automático
        con.setAutoCommit(false);

        // FASE 1: Insertar en personas
        ps1.setInt(1, codigo);
        ps1.setString(2, alumno.getNombre());
        int filasPersona = ps1.executeUpdate();

        // FASE 2: Insertar en alumnos
        ps2.setInt(1, codigo);
        ps2.setString(2, alumno.getTelefono());
        int filasAlumno = ps2.executeUpdate();

        // 3. CONFIRMACIÓN: Si ambas fueron exitosas, guardamos los cambios
        if (filasPersona > 0 && filasAlumno > 0) {
            con.commit();
            exito = true;
            System.out.println("Alumno agregado exitosamente con código: " + codigo);
        } else {
            // Si falla alguna, deshacemos lo que se haya hecho
            con.rollback();
            System.out.println("Error: No se pudo agregar el alumno. ¡Transacción revertida!");
        }
        // Si hay excepción antes del commit, la conexión se cierra sin commit → rollback automático
    } catch (SQLException e) {
        System.err.println("Error al agregar alumno: " + e.getMessage());
        e.printStackTrace();
    }
    return exito;
}
```

---

## Versión 3: Transacción y Código Autoincremental (Recomendada)

Esta es la versión más recomendada y la que generalmente se utiliza en aplicaciones reales. Utiliza la funcionalidad de código autoincremental de la tabla `personas` para delegar la generación del ID único a la base de datos y, al mismo tiempo, emplea una transacción para garantizar la integridad de los datos.

###  Explicación: Uso de Código Autoincremental

Cuando la columna codigo de la tabla `personas` está configurada como autoincremental:

- **Inserción sin ID:** El primer INSERT en `personas` no necesita el valor del código, ya que la base de datos lo genera automáticamente.
- **Recuperación de la Clave:** Es crucial que, inmediatamente después de insertar en `personas`, se solicite a la base de datos que devuelva el código que acaba de generar. Esto se hace mediante `Statement.RETURN_GENERATED_KEYS` y luego leyendo el resultado con `ps1.getGeneratedKeys()`.
- **Doble Uso del ID:** El código recién recuperado (`codigoGenerado`) se utiliza para la inserción posterior en la tabla `alumnos`, manteniendo la relación entre las dos tablas.

La Transacción asegura que si la segunda inserción (en alumnos) falla, la inserción en personas (que ya tiene su código asignado) sea deshecha.

###  Código Java (Versión 3 - Completa)

```java
// ============== 3. AGREGAR ALUMNO (CON TRANSACCIÓN Y CÓDIGO AUTOINCREMENTAL) ==============
/**
 * Agrega un Alumno insertando primero en 'personas' (generando código autoincremental),
 * recupera el código y luego lo usa para insertar en 'alumnos', todo dentro de una transacción.
 */
public boolean agregarAlumno(AlumnoVO alumno) {

    boolean exito = false;

    // sql1 NO incluye el código, ya que es autoincremental
    String sql1 = "INSERT INTO personas(nombre) VALUES (?)";
    // sql2 SÍ requiere el código generado
    String sql2 = "INSERT INTO alumnos(codigo, telefono) VALUES (?, ?)";

    try (Connection con = Conexion.obtener();
         // Importante: Statement.RETURN_GENERATED_KEYS pide la clave autogenerada
         PreparedStatement ps1 = con.prepareStatement(sql1, Statement.RETURN_GENERATED_KEYS)) {

        // 1. INICIO DE LA TRANSACCIÓN
        con.setAutoCommit(false);

        // FASE 3 & 4: Insertar en personas y solicitar la clave
        ps1.setString(1, alumno.getNombre());
        int filasPersona = ps1.executeUpdate();

        // OBTENER CLAVE GENERADA
        int codigoGenerado = 0;
        if (filasPersona > 0) {
            try (ResultSet rs = ps1.getGeneratedKeys()) {
                if (rs.next()) {
                    codigoGenerado = rs.getInt(1);
                    System.out.println("Código generado para persona: " + codigoGenerado);
                } else {
                    // Si no se pudo obtener la clave, se lanza una excepción para forzar el rollback
                    throw new SQLException("Error: No se pudo obtener el código autogenerado.");
                }
            }
        }

        // FASE 5: Insertar en alumnos usando el código generado
        try (PreparedStatement ps2 = con.prepareStatement(sql2)) {
            ps2.setInt(1, codigoGenerado);
            ps2.setString(2, alumno.getTelefono());
            int filasAlumno = ps2.executeUpdate();

            // 3. CONFIRMACIÓN
            if (filasPersona > 0 && filasAlumno > 0) {
                con.commit();
                exito = true;
                System.out.println("Alumno agregado exitosamente (Transacción Aprobada).");
            } else {
                con.rollback();
                System.out.println("Error: No se pudo completar la inserción. Transacción revertida.");
            }
        }
        // Si hay excepción antes del commit, la conexión se cierra sin commit → rollback automático
    } catch (SQLException e) {
        System.err.println("Error al agregar alumno: " + e.getMessage());
        e.printStackTrace();
    }
    return exito;
}
```

---

## 3.Actualizar Alumno 🔄<h2 id="actualizar-alumno"></h2>

La actualización también requiere una transacción, ya que actualiza datos distribuidos en ambas tablas, haremos primero sin transacción.

### Explicación: Actualización 

| FASE                      | Descripción y Notas Clave                                                                                                                                                           |
| ------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
|                                                                                   |
| **FASE 2: SQL**           | Se definen dos UPDATE: `sql1` para actualizar el nombre en `personas`, y `sql2` para actualizar el teléfono en `alumnos`. Ambos usan el `codigo` como condición (WHERE).            |
| **FASE 3 & 4: Ejecución** | Se preparan y ejecutan ambos PreparedStatement (ps1 y ps2).                                                                                                                         |
| **Confirmación**          | Si `filasPersona > 0` y `filasPersona > 0`  (lo que indica que se encontró el registro). Si el alumno existe, ambos updates deberían ser exitosos |
|                                                                               |
| **Finalización**          | Los recursos se cierran                                                                                                                 |

###  Código: Actualizar Alumno

```java
 // ============== ACTUALIZAR ALUMNO ==============
    public boolean actualizarAlumno(AlumnoVO alumno) {

        boolean exito = false;

        // FASE 2: Definir las sentencias SQL
        String sql1 = "UPDATE personas SET nombre = ? WHERE codigo = ?";
        String sql2 = "UPDATE alumnos SET telefono = ? WHERE codigo = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps1 = con.prepareStatement(sql1);
             PreparedStatement ps2 = con.prepareStatement(sql2)) {

            // FASE 3: Asignar parámetros
            ps1.setString(1, alumno.getNombre());
            ps1.setInt(2, alumno.getCodigo());

            ps2.setString(1, alumno.getTelefono());
            ps2.setInt(2, alumno.getCodigo());

            // FASE 4: Ejecutar las sentencias SQL
            int filasPersona = ps1.executeUpdate();
            int filasAlumno = ps2.executeUpdate();

            if ((filasPersona > 0) && (filasAlumno > 0)) {
                exito = true;
                System.out.println("Alumno actualizado: " + alumno.toString());
            } else {
                System.out.println("No se encontró alumno con código " + alumno.getCodigo());
            }
        } catch (SQLException e) {
            System.err.println("Error al actualizar alumno: " + e.getMessage());
            e.printStackTrace();
        }
        return exito;
    }

```
Este método debe hacerce con transacción, en dicho método habría que hacer:

FASE                      | Descripción y Notas Clave                                                                                                                                                           |
| ------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Transacción**           | Se usa `con.setAutoCommit(false)` para garantizar que ambos UPDATE se ejecuten correctamente o ninguno.                                                                             |
| **FASE 2: SQL**           | Se definen dos UPDATE: `sql1` para actualizar el nombre en `personas`, y `sql2` para actualizar el teléfono en `alumnos`. Ambos usan el `codigo` como condición (WHERE).            |
| **FASE 3 & 4: Ejecución** | Se preparan y ejecutan ambos PreparedStatement (ps1 y ps2).                                                                                                                         |
| **Confirmación**          | Si `filasPersona > 0`  y `filasAlumno > 0` (lo que indica que se encontró el registro), se llama a `con.commit()`. Si el alumno existe, ambos updates deberían ser exitosos, garantizando la atomicidad. |
| **Error/Reversión**       | Si no se encuentra la persona (`filasPersona == 0`) o si ocurre una excepción, se llama a `con.rollback()`.                                                                         |
| **Finalización**          | Los recursos se cierran y se restablece `con.setAutoCommit(true)`.                                                                                                                  |


###  Código: Actualizar Alumno con transacción

```java
 // ============== ACTUALIZAR ALUMNO con transacción ==============
    public boolean actualizarAlumno(AlumnoVO alumno) {

        boolean exito = false;

        // FASE 2: Definir las sentencias SQL
        String sql1 = "UPDATE personas SET nombre = ? WHERE codigo = ?";
        String sql2 = "UPDATE alumnos SET telefono = ? WHERE codigo = ?";

        try (Connection con = Conexion.obtener();
             PreparedStatement ps1 = con.prepareStatement(sql1);
             PreparedStatement ps2 = con.prepareStatement(sql2)) {

            // Desactivar autocommit para manejar transacción
            con.setAutoCommit(false);

            // FASE 3: Asignar parámetros
            ps1.setString(1, alumno.getNombre());
            ps1.setInt(2, alumno.getCodigo());

            ps2.setString(1, alumno.getTelefono());
            ps2.setInt(2, alumno.getCodigo());

            // FASE 4: Ejecutar las sentencias SQL
            int filasPersona = ps1.executeUpdate();
            int filasAlumno = ps2.executeUpdate();

            // Confirmar transacción si ambas filas fueron afectadas
            if (filasPersona > 0 && filasAlumno > 0) {
                con.commit();
                exito = true;
                System.out.println("Alumno actualizado: " + alumno.toString());
            } else {
                con.rollback();
                System.out.println("No se encontró alumno con código " + alumno.getCodigo());
            }
            // Si hay excepción antes del commit, la conexión se cierra sin commit → rollback automático
        } catch (SQLException e) {
            System.err.println("Error al actualizar alumno: " + e.getMessage());
            e.printStackTrace();
        }
        return exito;
    }
```
---
## 4.Eliminar Alumno 🗑️<h2 id="eliminar-alumno"></h2>

Esta operación solo necesita eliminar de la tabla personas.

###  Concepto Clave: ON DELETE CASCADE

Gracias a la definición de la tabla `alumnos` en SQL:

```sql
FOREIGN KEY (codigo) REFERENCES personas (codigo) ON DELETE CASCADE
```

Al ejecutar:

```sql
DELETE FROM personas WHERE codigo = ?;
```

El motor de la base de datos elimina automáticamente la fila asociada en la tabla `alumnos` (hija). Por lo tanto, no es necesario un DELETE explícito ni una transacción adicional.

###  Código: Eliminar Alumno

```java
// ============== ELIMINAR ALUMNO ==============
public boolean eliminarAlumno(int codigo) {

    boolean exito = false;

    // FASE 2: Solo eliminamos de personas, el CASCADE eliminará de alumnos automáticamente
    String sql = "DELETE FROM personas WHERE codigo = ?";

    try (Connection con = Conexion.obtener();
         PreparedStatement ps = con.prepareStatement(sql)) {

        // FASE 3: Asignar parámetros
        ps.setInt(1, codigo);

        // FASE 4: Ejecutar la sentencia SQL
        int filasAfectadas = ps.executeUpdate();
        exito = filasAfectadas > 0;

        if (exito) {
            System.out.println("Alumno con código " + codigo + " eliminado exitosamente");
        } else {
            System.out.println("No se encontró alumno con código " + codigo);
        }
    } catch (SQLException e) {
        System.err.println("Error al eliminar alumno: " + e.getMessage());
        e.printStackTrace();
    }
    return exito;
}
```

---

## 📋 Palabras clave

`AlumnoVO` · `AlumnoDAO` · `extends PersonaVO` · `herencia Java` · `doble INSERT` · `transacción` · `setAutoCommit` · `commit` · `rollback` · `JOIN` · `FK` · `ON DELETE CASCADE` · `telefono` · `tabla alumnos`

---

🧠 **[Autoevaluación — Herencia en Java y BD](auto-tema4)**

---

← [Introducción: Herencia](Introduccion-BD-Herencia) · [🏠 Inicio](Home) · [AlumnoControladorServlet →](Clase-AlumnoControladorServlet)
