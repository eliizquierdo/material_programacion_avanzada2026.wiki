Vamos a introducirnos en el uso de **Maven**, una herramienta muy utilizada en proyectos Java para automatizar la compilación y gestionar dependencias.\
Una de sus grandes ventajas es que nos permite **unificar la estructura del proyecto** y declarar todas sus librerías externas en un único archivo: `pom.xml`.

---

### 📁 Estructura típica de un proyecto Maven

Cuando creamos un proyecto con Maven, obtenemos una estructura estándar como esta:

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/7.png?raw=true" alt="Estructura de un proyecto web">
</p>

- `/src/main/webapp`: en esta carpeta colocamos los archivos web (HTML, JSP).
- `pom.xml`: es el corazón del proyecto, donde declaramos todo lo necesario para construirlo.

En el archivo `pom.xml` definimos elementos como:

- `groupId`: el grupo o institución responsable.
- `artifactId`: el nombre del proyecto.
- `version`: la versión del artefacto.

```xml
<project>
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.utu</groupId>
  <artifactId>demo</artifactId>
  <version>1.0</version>
</project>
```

---

## 💠 Crear un proyecto Maven en VSCode

Vamos a crear nuestro primer proyecto con Maven directamente desde Visual Studio Code:

1. Abrimos VSCode y seleccionamos una carpeta de trabajo con **Open Folder...**.
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/8.png?raw=true" alt="Ventana inicial de VSCode" width="500">
</p>

2. Nos dirigimos al ícono de **Explorador** (panel izquierdo).

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/9.png?raw=true" alt="Explorador de VSCode" width="500">
</p>

3. En la pestaña **Maven**, hacemos clic en el símbolo ➕.

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/10.png?raw=true" alt="Proyecto Maven en VSCode">
</p>

4. Elegimos la plantilla `maven-archetype-webapp`.
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/11.png?raw=true" alt="maven archetype webapp" width="300">
</p>

5. Aceptamos las opciones que nos propone (o personalizamos).

6. Ingresamos el número de versión (por ejemplo `1`) y confirmamos.

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/12.png?raw=true" alt="versión del proyecto" width="400">
</p>

Muestra lo que va a crear 

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/13.png?raw=true" alt="Datos del proyecto" width="400">
</p>

Damos enter para finalizar

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/14.png?raw=true" alt="Proyecto creado con exito" width="400">
</p>

VSCode va a generar el proyecto con la estructura que mencionamos antes.

Vamos a poder ver un archivo `index.jsp` como punto de inicio.

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/15.png?raw=true" alt="Index por defecto" width="500">
</p>

---

## 🧹 Agregar dependencias al `pom.xml`

Para que nuestra app web funcione correctamente, vamos a agregar una dependencia para trabajar con **servlets** y un **plugin para desplegar con Tomcat**.

### 📌 Servlet API

Entre las etiquetas `<dependencies>`, agregamos:

```xml
<dependency>
  <groupId>javax.servlet</groupId>
  <artifactId>javax.servlet-api</artifactId>
  <version>4.0.1</version>
  <scope>provided</scope>
</dependency>
```

### 📌 Plugin de Tomcat

Dentro de `<plugins><plugins>`, vamos a incluir:

```xml
<plugin>
  <groupId>org.apache.tomcat.maven</groupId>
  <artifactId>tomcat7-maven-plugin</artifactId>
  <version>2.2</version>
  <configuration>
    <path>/demo</path> <!-- Nombre del proyecto -->
    <port>8080</port>
  </configuration>
</plugin>
```

> ⚠️ También podés agregar estas dependencias gráficamente desde la pestaña Maven, haciendo clic derecho sobre “Dependencies” → “Add Dependency”.

---

## 🚀 Compilamos y ejecutamos el proyecto

Desde la terminal integrada (`Ctrl+Ñ`), escribimos:

```bash
mvn clean package
mvn tomcat7:run
```

Vamos a ver que se genera un `.war`, y luego el proyecto se desplegará localmente en:

```html
http://localhost:8080/demo
```

Que se verá así en el navegador

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/16.png?raw=true" alt="Hello World" width="500">
</p>

---

## 🧠 Editamos el archivo `index.jsp`

Vamos a editar el archivo `index.jsp` para probar que todo funciona:

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Hola desde VS con Maven</title>
</head>
   <body>
      <h1>Mi primer archivo JSP</h1>
      <p>Este es mi primer proyecto creado utilizando Maven y VS</p>
   </body>
</html>
```

Guardamos el archivo y recargamos el navegador. Ya deberíamos ver nuestra página personalizada.

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/17.png?raw=true" alt="Hola desde VS con Maven" width="400" >
</p>

---

## 🔁 Agregar un servlet

Para trabajar con servlets, vamos a crear una clase Java:

1. Creamos un **package** dentro de `/src/main/java`, por ejemplo `controlador`.
2. Dentro del package, creamos el archivo `PrimerServlet.java`.

```java
package controlador;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/Servlet1")
public class PrimerServlet extends HttpServlet {
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
          throws ServletException, IOException {
      response.setContentType("text/html;charset=UTF-8");
      response.getWriter().println("<h1>Hola desde el VS Code</h1>");
  }
}
```

3. En el archivo `index.jsp`, agregamos un enlace:

```html
<a href="Servlet1">Ir al servlet</a>
```

Repetimos los comandos para compilar y desplegar:

```bash
mvn clean package
mvn tomcat7:run
```

Y ahora, al hacer clic en el enlace, vamos a ver el contenido del servlet.

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-2/18.png?raw=true" alt="Servlet1" width="400" >
</p>
---

## 📥 Importar un proyecto Maven web a VSCode

Si ya tenemos un proyecto Maven web (por ejemplo desde Eclipse o NetBeans):

1. Abrimos VSCode.
2. Vamos a `File > Open Folder...` y seleccionamos la carpeta del proyecto.
3. VSCode detectará el `pom.xml` y preguntará si queremos importar el proyecto → seleccionamos **Sí**.

---

## 📄 Cosas que conviene revisar

| Elemento                | Recomendación                                        |
| ----------------------- | ---------------------------------------------------- |
| Plugin Tomcat           | Agregado al `pom.xml` para permitir despliegue local |
| Estructura del proyecto | `/src/main/java` y `/webapp` como carpetas estándar  |
| Extensiones en VSCode   | `Java Pack`, `Maven for Java`, `JSP Support`         |
| Variables de entorno    | `JAVA_HOME`, `MAVEN_HOME`, y `Path` configuradas     |

---

📦 [Descargar proyecto demo.zip](https://drive.google.com/file/d/1h1vHeaP-RL9eM4NgprmJDHNA0ARyWnI7/view?usp=sharing)
📦 [EjemploWebBasico.zip](https://drive.google.com/file/d/1QK9wj5YBJixVWK3mzMwrmbHB3COWcmiL/view?usp=sharing)

