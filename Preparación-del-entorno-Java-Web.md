<html>
<body>
<!--StartFragment--><html><head></head><body><p>En este recorrido, vamos a preparar nuestro entorno de trabajo, configurar las herramientas necesarias y desplegar nuestra primera aplicación web en Java. A medida que avancemos, iremos comprendiendo el propósito de cada paso y cómo se integra en el desarrollo profesional de software.</p>
<h1>🚀 Pasos para instalar desde Recursos</h1>
<blockquote>
<p>⚠️ <strong>Advertencia:</strong> Esta guía es válida únicamente para <strong>Windows 11</strong>.<br>
En caso de utilizar otro sistema operativo, consulta las páginas sugeridas aquí:<br>
👉 <a href="https://github.com/eliizquierdo/material_programacion_avanzada2026/wiki/Instalaci%C3%B3n-desde-la-carpeta-Recursos">Anexo</a></p>
</blockquote>
<p>📂 <strong>Carpeta recursos-instalacion disponible en GitHub:</strong><br>
👉 <a href="https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion">Acceder a recursos-instalacion</a></p>
<hr>
<blockquote>
<p>💡 <strong>VS Code y el Extension Pack for Java</strong> deben estar instalados antes de seguir. Si todavía no los tienes, revisa <a href="https://claude.ai/chat/Arrancando-con-vsCode">Primeros pasos en VS Code</a>.</p>
</blockquote>
<hr>
<h2>📂 Paso 1: Copiar carpetas necesarias</h2>
<p>Desde la carpeta <a href="https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion">recursos-instalacion</a>:</p>
<ul>
<li>Copiar <strong><code>apache-maven-3.9.10</code></strong> y <strong><code>apache-tomcat-10.1.x</code></strong> en <code>C:\</code>.</li>
</ul>
<blockquote>
<p>💡 Al descomprimir Tomcat, verificá que dentro de <code>C:\apache-tomcat-10.1.x</code> estén directamente las carpetas <code>bin</code>, <code>conf</code>, <code>webapps</code>, etc. Si en cambio aparece una subcarpeta con el mismo nombre repetida adentro, movés todo un nivel hacia arriba.</p>
</blockquote>
<hr>
<h2>☕ Paso 2: Instalar JDK 17 (**si no está instalado**)</h2>
Si tenes dudas si lo tenes instalado, abrí una terminal y ejecuta: **java -version**
<p>El instalador de JDK 17 pesa bastante, así que en vez de bajarlo desde <code>recursos-instalacion</code>, descargalo directo desde la página oficial de <strong>Eclipse Temurin</strong>:</p>
<p>👉 <a href="https://adoptium.net/temurin/releases/?version=17&amp;os=windows&amp;arch=x64">Descargar Eclipse Temurin JDK 17 (Windows x64, .msi)</a></p>
<ul>
<li>Elegí el paquete <strong>JDK</strong>, tipo <strong>.msi</strong>, para Windows x64.</li>
<li>Ejecutalo e instalá normalmente (dejá tildada la opción de agregar al PATH si la ofrece el instalador).</li>
</ul>
<hr>
<h2>📁 Paso 3: Descargar el proyecto demo</h2>
<ul>
<li>Descargá el archivo <strong><code>demo.zip</code></strong> desde el repositorio:<br>
👉 <a href="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/ProyectosZIP/demo.zip">demo.zip</a></li>
<li>Descomprimilo en la carpeta que prefieras (por ejemplo, en <strong>Workspace (carpeta donde guardas tus proyectos)</strong>).</li>
<li>Abrí la carpeta descomprimida con <strong>VS Code</strong> (<code>Archivo &gt; Abrir carpeta...</code>).</li>
</ul>
<hr>
<h2>🧹 Paso 4: Configurar variables de entorno de Java y Maven</h2>
<ol>
<li>Ir a <strong>Inicio &gt; Variables de entorno</strong> o clic derecho sobre <strong>Mi Equipo &gt; Propiedades</strong>.</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/7.png?raw=true" alt="Variables de entorno" width="400"&gt;            
&lt;/p&gt;
<ol start="2">
<li>Crear una variable del sistema para <strong>JAVA_HOME</strong>, apuntando a la carpeta del JDK 17 (por ejemplo <code>C:\Program Files\Eclipse Adoptium\jdk-17...</code>).</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/8.png?raw=true" alt="JAVA_HOME" width="500"&gt;
&lt;/p&gt;
<ol start="3">
<li>Crear una variable del sistema para <strong>MAVEN_HOME</strong>.</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/9.png?raw=true" alt="MAVEN_HOME" width="500"&gt;
&lt;/p&gt;
<ol start="4">
<li>
<p>Editar la variable <strong>Path</strong> y agregar:</p>
<pre><code>%JAVA_HOME%\bin
 y
%MAVEN_HOME%\bin
</code></pre>
</li>
<li>
<p>Editamos la variable <code>Path</code>:</p>
</li>
</ol>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/11.png?raw=true" alt="PATH " width="500"&gt;            
&lt;/p&gt;
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_1.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500"&gt;            
&lt;/p&gt;
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_2.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500"&gt;            
&lt;/p&gt;
<ol start="6">
<li>
<p>Verificamos:</p>
<pre><code class="language-bash">java -version
mvn -version
</code></pre>
</li>
</ol>
  &lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/java-version.png?raw=true" alt="java-version" width="500"&gt;            
&lt;/p&gt;
<blockquote>
<p>💡Reiniciar la maquina si no se reconocen las versiones de java y maven</p>
</blockquote>
<hr>
<h2>🧹 Paso 5: Probamos ejecutar el proyecto DEMO</h2>
<h3>1: Abrimos la carpeta del proyecto demo</h3>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/13.png?raw=true" alt="Abrir Carpeta"width="200" &gt;
&lt;/p&gt;
<h3>2: Desplegamos el proyecto a Tomcat</h3>
<p>Desde la terminal, dentro del proyecto, ejecutamos  <strong>(Ctrl+ñ para visualizarla si no está visible)</strong>:</p>
<pre><code class="language-bash">mvn clean package
mvn cargo:run
</code></pre>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/14.png?raw=true" alt="Terminal integrada en VS Code" &gt;
&lt;/p&gt;
<h3>3:Verificamos en el navegador</h3>
<pre><code class="language-html"> http://localhost:8080/demo
</code></pre>
&lt;p align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/6.png?raw=true" alt="Despliegue en el navegador" &gt;
&lt;/p&gt;
<p>Si aparece esta ventana es porque todo salió ok.
🎉 ¡Listo! Ahora contamos con un entorno de desarrollo Java Web completo, integrado con VSCode, Maven y Tomcat 10.1.</p>
<hr>
<h2>📜 Comandos útiles de Maven</h2>

Comando | Descripción
-- | --
mvn clean | Elimina archivos de compilación previos
mvn compile | Compila el código fuente
mvn package | Genera un .war (Web Application Archive)
mvn cargo:run | Ejecuta el Tomcat 10.1 instalado, desplegando el proyecto
mvn cargo:deploy | Despliega la app en el servidor Tomcat configurado


<hr>
<p>📦 Proyecto de ejemplo:
<a href="https://drive.google.com/file/d/1h1vHeaP-RL9eM4NgprmJDHNA0ARyWnI7/view?usp=sharing">Descargar Demo</a></p>
<hr>
<p>← <a href="https://claude.ai/chat/Arrancando-con-vsCode">Primeros pasos en VS Code</a> · <a href="https://claude.ai/chat/Home">🏠 Inicio</a> · <a href="https://claude.ai/chat/Como-usar-Codespace">☁️ Cómo usar Codespace →</a></p></body></html><!--EndFragment-->
</body>
</html>En este recorrido, vamos a preparar nuestro entorno de trabajo, configurar las herramientas necesarias y desplegar nuestra primera aplicación web en Java. A medida que avancemos, iremos comprendiendo el propósito de cada paso y cómo se integra en el desarrollo profesional de software.

# 🚀 Pasos para instalar desde Recursos
> ⚠️ **Advertencia:** Esta guía es válida únicamente para **Windows 11**.  
En caso de utilizar otro sistema operativo, consulta las páginas sugeridas aquí:  
👉 [[Anexo](https://github.com/eliizquierdo/material_programacion_avanzada2026/wiki/Instalaci%C3%B3n-desde-la-carpeta-Recursos)](https://github.com/eliizquierdo/material_programacion_avanzada2026/wiki/Instalaci%C3%B3n-desde-la-carpeta-Recursos)


📂 **Carpeta recursos-instalacion disponible en GitHub:**  
👉 [[Acceder a recursos-instalacion](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion)](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion)

---

> 💡 **VS Code y el Extension Pack for Java** deben estar instalados antes de seguir. Si todavía no los tienes, revisa [[Primeros pasos en VS Code](https://claude.ai/chat/Arrancando-con-vsCode)](Arrancando-con-vsCode).

---

## 📂 Paso 1: Copiar carpetas necesarias

Desde la carpeta [[recursos-instalacion](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion)](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/recursos-instalacion):

- Copiar **`apache-maven-3.9.10`** y **`apache-tomcat-10.1.x`** en `C:\`.

> 💡 Al descomprimir Tomcat, verificá que dentro de `C:\apache-tomcat-10.1.x` estén directamente las carpetas `bin`, `conf`, `webapps`, etc. Si en cambio aparece una subcarpeta con el mismo nombre repetida adentro, movés todo un nivel hacia arriba.

---

## ☕ Paso 2: Instalar JDK 17 (si no está instalado)

El instalador de JDK 17 pesa bastante, así que en vez de bajarlo desde `recursos-instalacion`, descargalo directo desde la página oficial de **Eclipse Temurin**:

👉 [[Descargar Eclipse Temurin JDK 17 (Windows x64, .msi)](https://adoptium.net/temurin/releases/?version=17&os=windows&arch=x64)](https://adoptium.net/temurin/releases/?version=17&os=windows&arch=x64)

- Elegí el paquete **JDK**, tipo **.msi**, para Windows x64.
- Ejecutalo e instalá normalmente (dejá tildada la opción de agregar al PATH si la ofrece el instalador).

---

## 📁 Paso 3: Descargar el proyecto demo

- Descargá el archivo **`[demo.zip](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/ProyectosZIP/demo.zip)`** desde el repositorio:  
  👉 [demo.zip](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/proyectos-teoricos/ProyectosZIP/demo.zip)
- Descomprimilo en la carpeta que prefieras (por ejemplo, en **Documentos**).
- Abrí la carpeta descomprimida con **VS Code** (`Archivo > Abrir carpeta...`).

---

## 🧹 Paso 4: Configurar variables de entorno de Java y Maven

1. Ir a **Inicio > Variables de entorno** o clic derecho sobre **Mi Equipo > Propiedades**.  

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/7.png?raw=true" alt="Variables de entorno" width="400">            
</p>

2. Crear una variable del sistema para **JAVA_HOME**, apuntando a la carpeta del JDK 17 (por ejemplo `C:\Program Files\Eclipse Adoptium\jdk-17...`).  

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/8.png?raw=true" alt="JAVA_HOME" width="500">
</p>

3. Crear una variable del sistema para **MAVEN_HOME**.  

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/9.png?raw=true" alt="MAVEN_HOME" width="500">
</p>


4. Editar la variable **Path** y agregar:  

   ```
   %JAVA_HOME%\bin
    y
   %MAVEN_HOME%\bin
   ```

5. Editamos la variable `Path`:

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/11.png?raw=true" alt="PATH " width="500">            
</p>

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_1.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_2.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

6. Verificamos:

   ```bash
   java -version
   mvn -version
   ```

  <p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/java-version.png?raw=true" alt="java-version" width="500">            
</p>

> 💡Reiniciar la maquina si no se reconocen las versiones de java y maven

---

## 🧹 Paso 5: Probamos ejecutar el proyecto DEMO

###  1: Abrimos la carpeta del proyecto demo

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/13.png?raw=true" alt="Abrir Carpeta"width="200" >
</p>

### 2: Desplegamos el proyecto a Tomcat

Desde la terminal, dentro del proyecto, ejecutamos  **(Ctrl+ñ para visualizarla si no está visible)**:

```bash
mvn clean package
mvn cargo:run
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/14.png?raw=true" alt="Terminal integrada en VS Code" >
</p>

### 3:Verificamos en el navegador

```html
 http://localhost:8080/demo
```
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/6.png?raw=true" alt="Despliegue en el navegador" >
</p>

Si aparece esta ventana es porque todo salió ok.
🎉 ¡Listo! Ahora contamos con un entorno de desarrollo Java Web completo, integrado con VSCode, Maven y Tomcat 10.1.


---

## 📜 Comandos útiles de Maven

| Comando              | Descripción                                        |
| -------------------- | -------------------------------------------------- |
| `mvn clean`          | Elimina archivos de compilación previos            |
| `mvn compile`        | Compila el código fuente                           |
| `mvn package`        | Genera un `.war` (Web Application Archive)         |
| `mvn cargo:run`      | Ejecuta el Tomcat 10.1 instalado, desplegando el proyecto |
| `mvn cargo:deploy`   | Despliega la app en el servidor Tomcat configurado |

---



📦 Proyecto de ejemplo:
[[Descargar Demo](https://drive.google.com/file/d/1h1vHeaP-RL9eM4NgprmJDHNA0ARyWnI7/view?usp=sharing)](https://drive.google.com/file/d/1h1vHeaP-RL9eM4NgprmJDHNA0ARyWnI7/view?usp=sharing) 

---

← [[Primeros pasos en VS Code](https://claude.ai/chat/Arrancando-con-vsCode)](Arrancando-con-vsCode) · [[🏠 Inicio](https://claude.ai/chat/Home)](Home) · [[☁️ Cómo usar Codespace →](https://claude.ai/chat/Como-usar-Codespace)](Como-usar-Codespace)