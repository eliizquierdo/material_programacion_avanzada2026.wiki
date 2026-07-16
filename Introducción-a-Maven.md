<html>
<body>
<!--StartFragment--><html><head></head><body><p>Vamos a introducirnos en el uso de <strong>Maven</strong>, una herramienta muy utilizada en proyectos Java para automatizar la compilación y gestionar dependencias.<br>
Una de sus grandes ventajas es que nos permite <strong>unificar la estructura del proyecto</strong> y declarar todas sus librerías externas en un único archivo: <code>pom.xml</code>.</p>
<hr>
<h3>📁 Estructura típica de un proyecto Maven</h3>
<p>Cuando creamos un proyecto con Maven, obtenemos una estructura estándar como esta:</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/7.png?raw=true" alt="Estructura de un proyecto web"&gt;
&lt;/p&gt;
<ul>
<li><code>/src/main/webapp</code>: en esta carpeta colocamos los archivos web (HTML, JSP).</li>
<li><code>pom.xml</code>: es el corazón del proyecto, donde declaramos todo lo necesario para construirlo.</li>
</ul>
<p>En el archivo <code>pom.xml</code> definimos elementos como:</p>
<ul>
<li><code>groupId</code>: el grupo o institución responsable.</li>
<li><code>artifactId</code>: el nombre del proyecto.</li>
<li><code>version</code>: la versión del artefacto.</li>
</ul>
<pre><code class="language-xml">&lt;project&gt;
  &lt;modelVersion&gt;4.0.0&lt;/modelVersion&gt;
  &lt;groupId&gt;com.utu&lt;/groupId&gt;
  &lt;artifactId&gt;demo1&lt;/artifactId&gt;
  &lt;version&gt;1.0&lt;/version&gt;
&lt;/project&gt;
</code></pre>
<hr>
<h2>💠 Crear un proyecto Maven en VSCode</h2>
<p>Vamos a crear nuestro primer proyecto con Maven directamente desde Visual Studio Code:</p>
<ol>
<li>Abrimos VSCode y seleccionamos una carpeta de trabajo con <strong>Open Folder...</strong>.</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/8.png?raw=true" alt="Ventana inicial de VSCode" width="500"&gt;
&lt;/p&gt;
<ol start="2">
<li>Nos dirigimos al ícono de <strong>Explorador</strong> (panel izquierdo).</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/9.png?raw=true" alt="Explorador de VSCode" width="500"&gt;
&lt;/p&gt;
<ol start="3">
<li>En la pestaña <strong>Maven</strong>, hacemos clic en el símbolo ➕.</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/10.png?raw=true" alt="Proyecto Maven en VSCode"&gt;
&lt;/p&gt;
<ol start="4">
<li>Elegimos la plantilla <code>maven-archetype-webapp</code>.</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/11.png?raw=true" alt="maven archetype webapp" width="300"&gt;
&lt;/p&gt;
<ol start="5">
<li>
<p>Aceptamos las opciones que nos propone (o personalizamos).</p>
</li>
<li>
<p>Ingresamos el número de versión (por ejemplo <code>1</code>) y confirmamos.</p>
</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/12.png?raw=true" alt="versión del proyecto" width="400"&gt;
&lt;/p&gt;
<p>Muestra lo que va a crear</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/13.png?raw=true" alt="Datos del proyecto" width="400"&gt;
&lt;/p&gt;
<p>Damos enter para finalizar</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/14.png?raw=true" alt="Proyecto creado con exito" width="400"&gt;
&lt;/p&gt;
<p>VSCode va a generar el proyecto con la estructura que mencionamos antes.</p>
<p>Vamos a poder ver un archivo <code>index.jsp</code> como punto de inicio.</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/15.png?raw=true" alt="Index por defecto" width="500"&gt;
&lt;/p&gt;
<hr>
<h2>🧹 Agregar dependencias al <code>pom.xml</code></h2>
<p>Para que nuestra app web funcione correctamente, vamos a agregar una dependencia para trabajar con <strong>servlets</strong> y un <strong>plugin para desplegar con Tomcat</strong>.</p>
<h3>📌 Servlet API</h3>
<p>Entre las etiquetas <code>&lt;dependencies&gt;</code>, agregamos:</p>
<pre><code class="language-xml">&lt;dependency&gt;
  &lt;groupId&gt;jakarta.servlet&lt;/groupId&gt;
  &lt;artifactId&gt;jakarta.servlet-api&lt;/artifactId&gt;
  &lt;version&gt;6.0.0&lt;/version&gt;
  &lt;scope&gt;provided&lt;/scope&gt;
&lt;/dependency&gt;
</code></pre>
<blockquote>
<p>⚠️ Ojo con el <code>groupId</code>/<code>artifactId</code>: es <code>jakarta.servlet</code> (no <code>javax.servlet</code>). Tomcat 10 y versiones posteriores usan el namespace <code>jakarta.*</code>, por eso también los <code>import</code> en el código Java van a cambiar más adelante.</p>
</blockquote>
<h3>📌 Plugin de Tomcat</h3>
<p>Dentro de <code>&lt;plugins&gt;</code>, vamos a incluir:</p>
<pre><code class="language-xml">&lt;plugin&gt;
  &lt;groupId&gt;org.codehaus.cargo&lt;/groupId&gt;
  &lt;artifactId&gt;cargo-maven3-plugin&lt;/artifactId&gt;
  &lt;version&gt;1.10.13&lt;/version&gt;
  &lt;configuration&gt;
    &lt;container&gt;
      &lt;containerId&gt;tomcat10x&lt;/containerId&gt;
      &lt;home&gt;C:\apache-tomcat-10.1.x&lt;/home&gt;
    &lt;/container&gt;
    &lt;configuration&gt;
      &lt;type&gt;existing&lt;/type&gt;
      &lt;home&gt;C:\apache-tomcat-10.1.x&lt;/home&gt;
    &lt;/configuration&gt;
  &lt;/configuration&gt;
&lt;/plugin&gt;
</code></pre>
<blockquote>
<p>⚠️ Reemplazamos <code>C:\apache-tomcat-10.1.x</code> por la ruta real donde descomprimimos nuestro Tomcat 10.1 (con el número de versión exacto).</p>
</blockquote>
<blockquote>
<p>⚠️ También puedes agregar la dependencia gráficamente desde la pestaña Maven, haciendo clic derecho sobre “Dependencies” → “Add Dependency”.</p>
</blockquote>
<hr>
<h2>🚀 Compilamos y ejecutamos el proyecto</h2>
<p>Desde la terminal integrada (<code>Ctrl+Ñ</code>), escribimos:</p>
<pre><code class="language-bash">mvn clean package
mvn cargo:run
</code></pre>
<p>Vamos a ver que se genera un <code>.war</code>, y luego el proyecto se desplegará en el Tomcat 10.1 instalado, accesible en:</p>
<pre><code class="language-html">http://localhost:8080/demo1
</code></pre>
<p>Que se verá así en el navegador</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/16.png?raw=true" alt="Hello World" width="500"&gt;
&lt;/p&gt;
<hr>
<h2>🧠 Editamos el archivo <code>index.jsp</code></h2>
<p>Vamos a editar el archivo <code>index.jsp</code> para probar que todo funciona:</p>
<pre><code class="language-html">&lt;!DOCTYPE html&gt;
&lt;html&gt;
  &lt;head&gt;
    &lt;meta charset="UTF-8" /&gt;
    &lt;title&gt;Hola desde VS con Maven&lt;/title&gt;
  &lt;/head&gt;
  &lt;body&gt;
    &lt;h1&gt;Mi primer archivo JSP&lt;/h1&gt;
    &lt;p&gt;Este es mi primer proyecto creado utilizando Maven y VS&lt;/p&gt;
  &lt;/body&gt;
&lt;/html&gt;
</code></pre>
<p>Guardamos el archivo y recargamos el navegador. Ya deberíamos ver nuestra página personalizada.</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/17.png?raw=true" alt="Hola desde VS con Maven" width="400" &gt;
&lt;/p&gt;
<hr>
<h2>🔁 Agregar un servlet</h2>
<p>Para trabajar con servlets, vamos a crear una clase Java:</p>
<p>Para ir acostumbrandonos a la estructura que usaremos más adelante lo haremos así:</p>
<ol>
<li>Creamos una <strong>carpeta</strong> (Folder) llamada <code>java</code> en <code>/src/main</code></li>
<li>Creamos un <strong>package</strong> dentro de <code>/src/main/java</code>, llamado <code>controlador</code>.</li>
<li>Dentro del package <code>controlador</code>, creamos el archivo <code>PrimerServlet.java</code>.</li>
</ol>
<p>Agregamos el siguiente código (más adelante se explicará) para probar:</p>
<pre><code class="language-java">package controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/Servlet1")
public class PrimerServlet extends HttpServlet {
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
          throws ServletException, IOException {
      response.setContentType("text/html;charset=UTF-8");
      response.getWriter().println("&lt;h1&gt;Hola desde el VS Code&lt;/h1&gt;");
  }
}
</code></pre>
<ol start="3">
<li>En el archivo <code>index.jsp</code>, agregamos un enlace:</li>
</ol>
<pre><code class="language-html">&lt;a href="Servlet1"&gt;Ir al servlet&lt;/a&gt;
</code></pre>
<p>Repetimos los comandos para compilar y desplegar:</p>
<pre><code class="language-bash">mvn clean package
mvn cargo:run
</code></pre>
<p>Y ahora, al hacer clic en el enlace, vamos a ver el contenido del servlet.</p>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/18.png?raw=true" alt="Servlet1" width="400" &gt;
&lt;/p&gt;
<hr>
<h2>📄 Cosas que conviene revisar</h2>

Elemento | Recomendación
-- | --
Plugin Tomcat | cargo-maven3-plugin agregado al pom.xml, apuntando a un Tomcat 10.1 instalado
Estructura del proyecto | /src/main/java y /webapp como carpetas estándar
Extensiones en VSCode | Java Pack, Maven for Java, JSP Support
Variables de entorno | JAVA_HOME (JDK 17), MAVEN_HOME, y Path configuradas
Imports en Servlets | jakarta.servlet.* (no javax.servlet.*)


<hr>
<blockquote>
<p>📦 <strong>Proyecto:</strong> <code>demo1</code> (Introducción a Maven) — <a href="https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/ejemplos-resueltos/demo1">⬇️ Descargar</a> · <a href="https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/demo1">☁️ Abrir en Codespace</a></p>
</blockquote>
<blockquote>
<p>📦 <strong>Proyecto:</strong> <code>EjemploWebBasico</code> — <a href="https://drive.google.com/file/d/1QK9wj5YBJixVWK3mzMwrmbHB3COWcmiL/view?usp=sharing">⬇️ Descargar ZIP</a> · <a href="https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/ejemplo-web-basico">☁️ Abrir en Codespace</a></p>
</blockquote>
<hr>
<h2>📋 Palabras clave</h2>
<p><code>Maven</code> · <code>pom.xml</code> · <code>dependencias</code> · <code>groupId</code> · <code>artifactId</code> · <code>version</code> · <code>maven-archetype-webapp</code> · <code>mvn clean package</code> · <code>cargo:run</code> · <code>jakarta.servlet-api</code> · <code>scope provided</code> · <code>estructura de proyecto Maven</code> · <code>cargo-maven3-plugin</code></p>
<hr>
<p>🧠 <strong><a href="https://claude.ai/chat/auto-maven">Autoevaluación — Maven</a></strong></p>
<hr>
<p>← <a href="https://claude.ai/chat/Mini-Tutorial-HTML">Mini Tutorial de HTML</a> · <a href="https://claude.ai/chat/Home">🏠 Inicio</a> · <a href="https://claude.ai/chat/Ciclo-de-una-peticion-web">Ciclo de una petición web →</a></p></body></html><!--EndFragment-->
</body>
</html>Vamos a introducirnos en el uso de **Maven**, una herramienta muy utilizada en proyectos Java para automatizar la compilación y gestionar dependencias.\
Una de sus grandes ventajas es que nos permite **unificar la estructura del proyecto** y declarar todas sus librerías externas en un único archivo: `pom.xml`.

---

### 📁 Estructura típica de un proyecto Maven

Cuando creamos un proyecto con Maven, obtenemos una estructura estándar como esta:

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/7.png?raw=true" alt="Estructura de un proyecto web">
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
  <artifactId>demo1</artifactId>
  <version>1.0</version>
</project>
```

---

## 💠 Crear un proyecto Maven en VSCode

Vamos a crear nuestro primer proyecto con Maven directamente desde Visual Studio Code:

1. Abrimos VSCode y seleccionamos una carpeta de trabajo con **Open Folder...**.
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/8.png?raw=true" alt="Ventana inicial de VSCode" width="500">
</p>

2. Nos dirigimos al ícono de **Explorador** (panel izquierdo).

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/9.png?raw=true" alt="Explorador de VSCode" width="500">
</p>

3. En la pestaña **Maven**, hacemos clic en el símbolo ➕.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/10.png?raw=true" alt="Proyecto Maven en VSCode">
</p>

4. Elegimos la plantilla `maven-archetype-webapp`.
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/11.png?raw=true" alt="maven archetype webapp" width="300">
</p>

5. Aceptamos las opciones que nos propone (o personalizamos).

6. Ingresamos el número de versión (por ejemplo `1`) y confirmamos.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/12.png?raw=true" alt="versión del proyecto" width="400">
</p>

Muestra lo que va a crear

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/13.png?raw=true" alt="Datos del proyecto" width="400">
</p>

Damos enter para finalizar

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/14.png?raw=true" alt="Proyecto creado con exito" width="400">
</p>

VSCode va a generar el proyecto con la estructura que mencionamos antes.

Vamos a poder ver un archivo `index.jsp` como punto de inicio.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/15.png?raw=true" alt="Index por defecto" width="500">
</p>

---

## 🧹 Agregar dependencias al `pom.xml`

Para que nuestra app web funcione correctamente, vamos a agregar una dependencia para trabajar con **servlets** y un **plugin para desplegar con Tomcat**.

### 📌 Servlet API

Entre las etiquetas `<dependencies>`, agregamos:

```xml
<dependency>
  <groupId>jakarta.servlet</groupId>
  <artifactId>jakarta.servlet-api</artifactId>
  <version>6.0.0</version>
  <scope>provided</scope>
</dependency>
```

> ⚠️ Ojo con el `groupId`/`artifactId`: es `jakarta.servlet` (no `javax.servlet`). Tomcat 10 y versiones posteriores usan el namespace `jakarta.*`, por eso también los `import` en el código Java van a cambiar más adelante.

### 📌 Plugin de Tomcat

Dentro de `<plugins>`, vamos a incluir:

```xml
<plugin>
  <groupId>org.codehaus.cargo</groupId>
  <artifactId>cargo-maven3-plugin</artifactId>
  <version>1.10.13</version>
  <configuration>
    <container>
      <containerId>tomcat10x</containerId>
      <home>C:\apache-tomcat-10.1.x</home>
    </container>
    <configuration>
      <type>existing</type>
      <home>C:\apache-tomcat-10.1.x</home>
    </configuration>
  </configuration>
</plugin>
```

> ⚠️ Reemplazamos `C:\apache-tomcat-10.1.x` por la ruta real donde descomprimimos nuestro Tomcat 10.1 (con el número de versión exacto).

> ⚠️ También puedes agregar la dependencia gráficamente desde la pestaña Maven, haciendo clic derecho sobre “Dependencies” → “Add Dependency”.

---

## 🚀 Compilamos y ejecutamos el proyecto

Desde la terminal integrada (`Ctrl+Ñ`), escribimos:

```bash
mvn clean package
mvn cargo:run
```

Vamos a ver que se genera un `.war`, y luego el proyecto se desplegará en el Tomcat 10.1 instalado, accesible en:

```html
http://localhost:8080/demo1
```

Que se verá así en el navegador

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/16.png?raw=true" alt="Hello World" width="500">
</p>

---

## 🧠 Editamos el archivo `index.jsp`

Vamos a editar el archivo `index.jsp` para probar que todo funciona:

```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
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
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/17.png?raw=true" alt="Hola desde VS con Maven" width="400" >
</p>

---

## 🔁 Agregar un servlet

Para trabajar con servlets, vamos a crear una clase Java:

Para ir acostumbrandonos a la estructura que usaremos más adelante lo haremos así:

1. Creamos una **carpeta** (Folder) llamada `java` en `/src/main`
2. Creamos un **package** dentro de `/src/main/java`, llamado `controlador`.
3. Dentro del package `controlador`, creamos el archivo `PrimerServlet.java`.

Agregamos el siguiente código (más adelante se explicará) para probar:

```java
package controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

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
mvn cargo:run
```

Y ahora, al hacer clic en el enlace, vamos a ver el contenido del servlet.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema1-manejo-basico/18.png?raw=true" alt="Servlet1" width="400" >
</p>

---

## 📄 Cosas que conviene revisar

| Elemento                | Recomendación                                        |
| ----------------------- | ---------------------------------------------------- |
| Plugin Tomcat           | `cargo-maven3-plugin` agregado al `pom.xml`, apuntando a un Tomcat 10.1 instalado |
| Estructura del proyecto | `/src/main/java` y `/webapp` como carpetas estándar  |
| Extensiones en VSCode   | `Java Pack`, `Maven for Java`, `JSP Support`         |
| Variables de entorno    | `JAVA_HOME` (JDK 17), `MAVEN_HOME`, y `Path` configuradas |
| Imports en Servlets     | `jakarta.servlet.*` (no `javax.servlet.*`)           |

---

> 📦 **Proyecto:** `demo1` (Introducción a Maven) — [[⬇️ Descargar](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/ejemplos-resueltos/demo1)](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/ejemplos-resueltos/demo1) · [[☁️ Abrir en Codespace](https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/demo1)](https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/demo1)

> 📦 **Proyecto:** `EjemploWebBasico` — [[⬇️ Descargar ZIP](https://drive.google.com/file/d/1QK9wj5YBJixVWK3mzMwrmbHB3COWcmiL/view?usp=sharing)](https://drive.google.com/file/d/1QK9wj5YBJixVWK3mzMwrmbHB3COWcmiL/view?usp=sharing) · [[☁️ Abrir en Codespace](https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/ejemplo-web-basico)](https://codespaces.new/Programacion2-Teoricos/javaWeb/tree/ejemplo-web-basico)

---

## 📋 Palabras clave

`Maven` · `pom.xml` · `dependencias` · `groupId` · `artifactId` · `version` · `maven-archetype-webapp` · `mvn clean package` · `cargo:run` · `jakarta.servlet-api` · `scope provided` · `estructura de proyecto Maven` · `cargo-maven3-plugin`

---

🧠 **[[Autoevaluación — Maven](https://claude.ai/chat/auto-maven)](auto-maven)**


---

← [[Mini Tutorial de HTML](https://claude.ai/chat/Mini-Tutorial-HTML)](Mini-Tutorial-HTML) · [[🏠 Inicio](https://claude.ai/chat/Home)](Home) · [[Ciclo de una petición web →](https://claude.ai/chat/Ciclo-de-una-peticion-web)](Ciclo-de-una-peticion-web)
 