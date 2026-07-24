<html>
<body>
<!--StartFragment--><html><head></head><body><h1>Instalación Automática con Script (Ubuntu)</h1>
<p>Guía paso a paso para dejar el entorno Java Web (JDK 17 + Maven + Tomcat + VS Code) listo en una máquina <strong>Ubuntu</strong> usando el script <code>instalar-entorno-java-web-ubuntu.sh</code>, en vez de instalar todo a mano.</p>
<p>📄 <strong>Script:</strong> <a href="https://claude.ai/blob/main/recursos-instalacion-ubuntu/instalar-entorno-java-web-ubuntu.sh"><code>instalar-entorno-java-web-ubuntu.sh</code></a></p>
<p>📦 <strong>Carpeta de recursos (pesada, no está en el repo):</strong> <a href="https://claude.ai/chat/PONER_LINK_DE_DRIVE_ACA">Descargar desde Google Drive</a></p>
<hr>
<h2>1. Preparar la carpeta <code>recursos-instalacion-ubuntu</code></h2>
<p>Armar esa carpeta (en el USB o la red) con todo junto, incluyendo el script:</p>
<ul>
<li><code>apache-maven-3.9.10/</code> (la misma que en Windows)</li>
<li><code>apache-tomcat-10.1.x/</code> (la misma que en Windows)</li>
<li>El <code>.tar.gz</code> del JDK 17 (Eclipse Temurin, Linux x64)</li>
<li><code>code_*.deb</code> (instalador oficial de VS Code para Debian/Ubuntu)</li>
<li>La carpeta <code>extensions/</code> con los <code>.vsix</code> (los mismos que en Windows)</li>
<li>La carpeta <code>demo17/</code> ya descomprimida (no un <code>.zip</code>)</li>
<li><code>instalar-entorno-java-web-ubuntu.sh</code> (el script va <strong>dentro</strong> de esta misma carpeta)</li>
</ul>
<p>Fuentes oficiales y links de extensiones para actualizar esta carpeta: ver la sección <strong>Fuentes oficiales</strong> más abajo.</p>
<h2>2. Copiar la carpeta y darle permiso de ejecución al script</h2>
<p>Copiar toda la carpeta <code>recursos-instalacion-ubuntu</code> (con el script adentro) desde el USB o la red a la máquina, por ejemplo a <code>~/recursos-instalacion-ubuntu</code>. Luego, en una terminal:</p>
<pre><code class="language-bash">cd ~/recursos-instalacion-ubuntu
chmod +x instalar-entorno-java-web-ubuntu.sh
</code></pre>
<p><code>chmod +x</code> es el equivalente a "permitir la ejecución de scripts" de Windows — sin esto, la terminal se niega a correrlo aunque tengas <code>sudo</code>.</p>
<h2>3. Ejecutar el script con sudo</h2>
<p>Como ya estás parado dentro de <code>~/recursos-instalacion-ubuntu</code>, <code>--recursos</code> apunta a esa misma carpeta.</p>
<p><strong>Opción A — instalación normal</strong> (deja todo listo, pero el <code>mvn clean package</code> / <code>mvn cargo:run</code> se corren a mano después):</p>
<pre><code class="language-bash">sudo ./instalar-entorno-java-web-ubuntu.sh --recursos ~/recursos-instalacion-ubuntu
</code></pre>
<p><strong>Opción B — instalación + demo automático</strong> (agrega el flag <code>--ejecutar-demo</code> para que, al final, el script compile el proyecto y levante Tomcat automáticamente):</p>
<pre><code class="language-bash">sudo ./instalar-entorno-java-web-ubuntu.sh --recursos ~/recursos-instalacion-ubuntu --ejecutar-demo
</code></pre>
<p>Si se omite <code>--recursos</code>, el script busca en <code>/media/$USER/recursos-instalacion-ubuntu</code> por defecto (típico punto de montaje de un USB).</p>
<h2>4. Responder la pregunta de <code>vs_workspace</code></h2>
<p>En algún punto el script va a preguntar dónde crear la carpeta <code>vs_workspace</code>. Escribir una ruta o simplemente presionar <code>Enter</code> para usar el home del usuario. El proyecto <code>demo17</code> se copia adentro de esa carpeta.</p>
<h2>5. Revisar la salida y probar el demo</h2>
<p>Al final el script muestra las versiones de <code>java</code> y <code>mvn</code> detectadas.</p>
<ul>
<li>
<p>Si se usó <strong><code>--ejecutar-demo</code></strong>: Tomcat ya queda corriendo (<code>Ctrl+C</code> para detenerlo). Abrir el navegador en <code>http://localhost:8080/demo</code>.</p>
</li>
<li>
<p>Si <strong>no</strong> se usó <code>--ejecutar-demo</code>: entrar a la carpeta <code>demo17</code> dentro de <code>vs_workspace</code> y correr a mano:</p>
<pre><code class="language-bash">mvn clean package
mvn cargo:run -Dtomcat.home=/opt/apache-tomcat-10.1.x
</code></pre>
<p>(ajustando <code>10.1.x</code> a la versión real de la carpeta de Tomcat instalada). Luego abrir <code>http://localhost:8080/demo</code>. El <code>-Dtomcat.home</code> es necesario porque el <code>pom.xml</code> trae por defecto la ruta de Windows.</p>
</li>
</ul>
<h2>Si el puerto 8080 ya está en uso</h2>
<p>Puede pasar si quedó un Tomcat colgado de un intento anterior. Para liberarlo antes de volver a correr <code>mvn cargo:run</code>:</p>
<pre><code class="language-bash">sudo fuser -k 8080/tcp
</code></pre>
<p>Si <code>fuser</code> no está instalado: <code>sudo apt install psmisc</code>, o como alternativa: <code>sudo lsof -i :8080</code> para ver el PID y después <code>sudo kill -9 &lt;PID&gt;</code>.</p>
<hr>
<h2>Fuentes oficiales (por si hay que actualizar la carpeta)</h2>

Componente | Fuente oficial
-- | --
Apache Maven 3.9.10 | https://maven.apache.org/download.cgi
Apache Tomcat 10.1.x | https://tomcat.apache.org/download-10.cgi
Eclipse Temurin JDK 17 (Linux x64, .tar.gz) | https://adoptium.net/temurin/releases/?version=17&os=linux&arch=x64
Visual Studio Code (.deb) | https://code.visualstudio.com/download
demo17 | Ya está en este repo: proyectos-teoricos/demo/demo17.zip


<blockquote>
<p>⚠️ El link de <code>redhat.java</code> usa un número de versión fijo (<code>1.55.2026060409</code>) en vez de <code>latest</code>, porque la API del marketplace no combina el alias <code>latest</code> con <code>?targetPlatform=</code>. Cuando haya que actualizarlo, buscar la versión actual en su <a href="https://marketplace.visualstudio.com/items?itemName=redhat.java">página del marketplace</a> y reemplazarla ahí.</p>
</blockquote>
<p>Los archivos descargados a veces llegan sin extensión o como <code>.gz</code> — hay que renombrarlos a <code>.vsix</code> antes de ponerlos en la carpeta <code>extensions/</code>.</p>
<hr>
<p>← <a href="https://claude.ai/chat/Instalacion-Automatica-Script">Instalación Automática con Script (Windows)</a> · <a href="https://claude.ai/chat/Home">🏠 Inicio</a></p></body></html><!--EndFragment-->
</body>
</html># Instalación Automática con Script (Ubuntu)

Guía paso a paso para dejar el entorno Java Web (JDK 17 + Maven + Tomcat + VS Code) listo en una máquina **Ubuntu** usando el script `instalar-entorno-java-web-ubuntu.sh`, en vez de instalar todo a mano.

📄 **Script:** [`[instalar-entorno-java-web-ubuntu.sh](https://claude.ai/blob/main/recursos-instalacion-ubuntu/instalar-entorno-java-web-ubuntu.sh)`](../blob/main/recursos-instalacion-ubuntu/instalar-entorno-java-web-ubuntu.sh)

📦 **Carpeta de recursos (pesada, no está en el repo):** [[Descargar desde Google Drive](https://claude.ai/chat/PONER_LINK_DE_DRIVE_ACA)](PONER_LINK_DE_DRIVE_ACA)

---

## 1. Preparar la carpeta `recursos-instalacion-ubuntu`

Armar esa carpeta (en el USB o la red) con todo junto, incluyendo el script:

- `apache-maven-3.9.10/` (la misma que en Windows)
- `apache-tomcat-10.1.x/` (la misma que en Windows)
- El `.tar.gz` del JDK 17 (Eclipse Temurin, Linux x64)
- `code_*.deb` (instalador oficial de VS Code para Debian/Ubuntu)
- La carpeta `extensions/` con los `.vsix` (los mismos que en Windows)
- La carpeta `demo17/` ya descomprimida (no un `.zip`)
- `instalar-entorno-java-web-ubuntu.sh` (el script va **dentro** de esta misma carpeta)

Fuentes oficiales y links de extensiones para actualizar esta carpeta: ver la sección **Fuentes oficiales** más abajo.

## 2. Copiar la carpeta y darle permiso de ejecución al script

Copiar toda la carpeta `recursos-instalacion-ubuntu` (con el script adentro) desde el USB o la red a la máquina, por ejemplo a `~/recursos-instalacion-ubuntu`. Luego, en una terminal:

```bash
cd ~/recursos-instalacion-ubuntu
chmod +x instalar-entorno-java-web-ubuntu.sh
```

`chmod +x` es el equivalente a "permitir la ejecución de scripts" de Windows — sin esto, la terminal se niega a correrlo aunque tengas `sudo`.

## 3. Ejecutar el script con sudo

Como ya estás parado dentro de `~/recursos-instalacion-ubuntu`, `--recursos` apunta a esa misma carpeta.

**Opción A — instalación normal** (deja todo listo, pero el `mvn clean package` / `mvn cargo:run` se corren a mano después):

```bash
sudo ./instalar-entorno-java-web-ubuntu.sh --recursos ~/recursos-instalacion-ubuntu
```

**Opción B — instalación + demo automático** (agrega el flag `--ejecutar-demo` para que, al final, el script compile el proyecto y levante Tomcat automáticamente):

```bash
sudo ./instalar-entorno-java-web-ubuntu.sh --recursos ~/recursos-instalacion-ubuntu --ejecutar-demo
```

Si se omite `--recursos`, el script busca en `/media/$USER/recursos-instalacion-ubuntu` por defecto (típico punto de montaje de un USB).

## 4. Responder la pregunta de `vs_workspace`

En algún punto el script va a preguntar dónde crear la carpeta `vs_workspace`. Escribir una ruta o simplemente presionar `Enter` para usar el home del usuario. El proyecto `demo17` se copia adentro de esa carpeta.

## 5. Revisar la salida y probar el demo

Al final el script muestra las versiones de `java` y `mvn` detectadas.

- Si se usó **`--ejecutar-demo`**: Tomcat ya queda corriendo (`Ctrl+C` para detenerlo). Abrir el navegador en `http://localhost:8080/demo`.
- Si **no** se usó `--ejecutar-demo`: entrar a la carpeta `demo17` dentro de `vs_workspace` y correr a mano:

  ```bash
  mvn clean package
  mvn cargo:run -Dtomcat.home=/opt/apache-tomcat-10.1.x
  ```

  (ajustando `10.1.x` a la versión real de la carpeta de Tomcat instalada). Luego abrir `http://localhost:8080/demo`. El `-Dtomcat.home` es necesario porque el `pom.xml` trae por defecto la ruta de Windows.

## Si el puerto 8080 ya está en uso

Puede pasar si quedó un Tomcat colgado de un intento anterior. Para liberarlo antes de volver a correr `mvn cargo:run`:

```bash
sudo fuser -k 8080/tcp
```

Si `fuser` no está instalado: `sudo apt install psmisc`, o como alternativa: `sudo lsof -i :8080` para ver el PID y después `sudo kill -9 <PID>`.

---

## Fuentes oficiales (por si hay que actualizar la carpeta)

| Componente | Fuente oficial |
|---|---|
| Apache Maven 3.9.10 | https://maven.apache.org/download.cgi |
| Apache Tomcat 10.1.x | https://tomcat.apache.org/download-10.cgi |
| Eclipse Temurin JDK 17 (Linux x64, .tar.gz) | https://adoptium.net/temurin/releases/?version=17&os=linux&arch=x64 |
| Visual Studio Code (.deb) | https://code.visualstudio.com/download |
| `demo17` | Ya está en este repo: [`[proyectos-teoricos/demo/demo17.zip](https://claude.ai/blob/main/proyectos-teoricos/demo/demo17.zip)`](../blob/main/proyectos-teoricos/demo/demo17.zip) |

### Extensiones de VS Code (`.vsix`)

Mismos `.vsix` que en Windows — no cambian entre sistemas operativos:

| Extensión | Link de descarga |
|---|---|
| Language Support for Java (Red Hat) | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/redhat/vsextensions/java/1.55.2026060409/vspackage?targetPlatform=linux-x64` |
| Debugger for Java | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-debug/latest/vspackage` |
| JSP Language Support | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/samuel-weinhardt/vsextensions/vscode-jsp-lang/latest/vspackage` |
| Database Client JDBC | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/cweijan/vsextensions/dbclient-jdbc/latest/vspackage` |
| MySQL (cweijan) | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/cweijan/vsextensions/vscode-mysql-client2/latest/vspackage` |

> ⚠️ El link de `redhat.java` usa un número de versión fijo (`1.55.2026060409`) en vez de `latest`, porque la API del marketplace no combina el alias `latest` con `?targetPlatform=`. Cuando haya que actualizarlo, buscar la versión actual en su [[página del marketplace](https://marketplace.visualstudio.com/items?itemName=redhat.java)](https://marketplace.visualstudio.com/items?itemName=redhat.java) y reemplazarla ahí.

Los archivos descargados a veces llegan sin extensión o como `.gz` — hay que renombrarlos a `.vsix` antes de ponerlos en la carpeta `extensions/`.

---

← [[Instalación Automática con Script (Windows)](https://claude.ai/chat/Instalacion-Automatica-Script)](Instalacion-Automatica-Script) · [[🏠 Inicio](https://claude.ai/chat/Home)](Home)