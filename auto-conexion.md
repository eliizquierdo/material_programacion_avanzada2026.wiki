# 🧠 Autoevaluación — Clase Conexion

Responde cada pregunta antes de ver la respuesta.

---

### Pregunta 1
¿Por qué se crea una clase `Conexion` separada en lugar de escribir el código de conexión dentro de cada método del DAO?

- A) Porque Java no permite escribir código de conexión en los DAOs
- B) Para centralizar los parámetros de conexión en un solo lugar y evitar repetición de código
- C) Porque la clase `Conexion` es obligatoria para que JDBC funcione
- D) Para que el Servlet pueda acceder directamente a la base de datos

<details>
<summary>Ver respuesta</summary>

✅ **B) Para centralizar los parámetros de conexión en un solo lugar y evitar repetición de código**

💡 Sin la clase `Conexion`, cada método del DAO repetiría la URL, usuario y contraseña. Si la contraseña cambia, habría que buscarla y cambiarla en 10 lugares. La clase `Conexion` lo centraliza.
</details>

---

### Pregunta 2
¿Qué es el archivo `db.properties` y por qué se usa?

- A) Un archivo de estilos CSS para las páginas de la aplicación
- B) Un archivo de configuración que almacena las credenciales de la BD fuera del código Java
- C) El archivo principal de configuración de Tomcat
- D) Un archivo de Maven que define las dependencias del proyecto

<details>
<summary>Ver respuesta</summary>

✅ **B) Un archivo de configuración que almacena las credenciales de la BD fuera del código Java**

💡 Si las credenciales estuvieran en el `.java`, aparecerían en el repositorio de GitHub. En un `.properties` separado, se pueden excluir del repositorio. Además, para cambiar la contraseña no hay que recompilar.
</details>

---

### Pregunta 3
¿Qué es el patrón Static Factory Method y cómo lo aplica la clase `Conexion`?

- A) Un patrón que crea automáticamente la base de datos
- B) Un método `static` que crea y devuelve objetos sin usar `new` desde fuera de la clase
- C) Un método que crea múltiples instancias de `Conexion` en paralelo
- D) Un patrón de diseño exclusivo de Maven

<details>
<summary>Ver respuesta</summary>

✅ **B) Un método `static` que crea y devuelve objetos sin usar `new` desde fuera de la clase**

💡 `Conexion.obtener()` es un método estático que devuelve un objeto `Connection`. El DAO lo llama sin crear una instancia de `Conexion`, simplificando el código: `Connection con = Conexion.obtener();`
</details>

---

### Pregunta 4
¿Qué información contiene una URL JDBC como `jdbc:mysql://localhost:3306/escuela`?

- A) Solo el nombre de la base de datos
- B) El protocolo (jdbc:mysql), el servidor (localhost), el puerto (3306) y el nombre de la BD (escuela)
- C) El nombre de usuario y la contraseña
- D) La versión de MySQL instalada en el servidor

<details>
<summary>Ver respuesta</summary>

✅ **B) El protocolo (jdbc:mysql), el servidor (localhost), el puerto (3306) y el nombre de la BD (escuela)**

💡 La URL JDBC tiene esta estructura: `jdbc:[subprotocolo]://[servidor]:[puerto]/[baseDatos]?[parámetros]`. Cada parte es necesaria para que el driver de MySQL localice y se conecte a la base de datos correcta.
</details>

---

### Pregunta 5
¿Qué ventaja tiene `try-with-resources` al usar la conexión en el DAO?

- A) Hace las consultas SQL más rápidas
- B) Cierra automáticamente la conexión, PreparedStatement y ResultSet al salir del bloque, incluso si hay un error
- C) Permite hacer múltiples conexiones simultáneas
- D) Convierte automáticamente los resultados de SQL a objetos Java

<details>
<summary>Ver respuesta</summary>

✅ **B) Cierra automáticamente la conexión, PreparedStatement y ResultSet al salir del bloque, incluso si hay un error**

💡 Sin `try-with-resources`, si ocurre una excepción, la conexión podría no cerrarse nunca (memory leak). Con `try-with-resources`, Java llama a `close()` automáticamente al salir del bloque `try`.
</details>

---

### Pregunta 6
¿Por qué no se deben hardcodear las credenciales de la base de datos directamente en el código Java?

- A) Porque Java no permite strings con caracteres especiales como `@` o `#`
- B) Porque si el código se sube a GitHub u otro repositorio, las credenciales quedan expuestas públicamente
- C) Porque Tomcat no puede leer strings hardcodeados
- D) Porque el compilador de Java lo prohíbe

<details>
<summary>Ver respuesta</summary>

✅ **B) Porque si el código se sube a GitHub u otro repositorio, las credenciales quedan expuestas públicamente**

💡 Las credenciales en el código son un problema de seguridad clásico. Usando `db.properties` y excluyendo ese archivo del repositorio (con `.gitignore`), las credenciales no se exponen al subir el código.
</details>

---

### Pregunta 7
¿Para qué sirve el parámetro `useSSL=false` en la URL JDBC?

- A) Para deshabilitar la autenticación de usuarios en MySQL
- B) Para desactivar SSL en entornos de desarrollo y evitar advertencias de certificado
- C) Para permitir conexiones remotas a la base de datos
- D) Para usar la versión anterior de MySQL

<details>
<summary>Ver respuesta</summary>

✅ **B) Para desactivar SSL en entornos de desarrollo y evitar advertencias de certificado**

💡 En desarrollo local, no necesitamos cifrado SSL. Sin `useSSL=false`, el driver de MySQL muestra advertencias molestas o errores de certificado. En producción real, sí debería activarse SSL.
</details>

---

🏠 [Volver al índice](Home)


---

← [Volver a Clase Conexion](S3.3.2-Clase-Conexion) · [🏠 Inicio](Home)
