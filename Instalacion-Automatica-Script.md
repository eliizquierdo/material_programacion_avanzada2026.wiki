<html>
<body>
<!--StartFragment--><html><head></head><body><h1>Instalación Automática con Script</h1>
<p>Guía paso a paso para dejar el entorno Java Web (JDK 17 + Maven + Tomcat + VS Code) listo en una máquina Windows 10/11 usando el script <code>instalar-entorno-java-web.ps1</code>, en vez de seguir los pasos manuales de <a href="https://claude.ai/chat/Preparaci%C3%B3n-del-entorno-Java-Web">Preparación del entorno Java Web</a>.</p>
<blockquote>
<p>⚠️ Válido únicamente para <strong>Windows 10 y 11</strong>. Requiere ejecutarse como Administrador.</p>
</blockquote>
<p>📄 <strong>Script:</strong> <a href="https://drive.google.com/file/d/174dIeS77YWe6Qghj8-6dGkZoY4sqhkUV/view?usp=sharing"><code>instalar-entorno-java-web.ps1</code></a></p>
<p>📦 <strong>Carpeta de recursos (pesada, no está en el repo):</strong> <a href="https://drive.google.com/drive/folders/1WFZ1Qs6bAy9l4hPyyYQ0quy2gCn8w92L?usp=sharing">Descargar desde Google Drive</a></p>
<hr>
<h2>1. Preparar la carpeta <code>recursos-instalacion</code></h2>
<p>Armar esa carpeta (en el USB o la red) con todo junto, incluyendo el script:</p>
<ul>
<li><code>apache-maven-3.9.10\</code></li>
<li><code>apache-tomcat-10.1.x\</code></li>
<li>El instalador <code>.msi</code> del JDK 17 (Eclipse Temurin)</li>
<li><code>VSCodeSetup*.exe</code> (instalador de sistema de VS Code)</li>
<li>La carpeta <code>extensions\</code> con todos los <code>.vsix</code></li>
<li>La carpeta <code>demo17\</code> ya descomprimida (no un <code>.zip</code>)</li>
<li><code>instalar-entorno-java-web.ps1</code> (el script va <strong>dentro</strong> de esta misma carpeta)</li>
</ul>
<p>Fuentes oficiales y links de extensiones para actualizar esta carpeta: ver la sección <strong>Fuentes oficiales</strong> más abajo.</p>
<h2>2. Copiar la carpeta a C:\ y ubicarse en ella</h2>
<p>Copiar toda la carpeta <code>recursos-instalacion</code> (con el script adentro) desde el USB o la red al disco <code>C:\</code> de la máquina, por ejemplo a <code>C:\recursos-instalacion</code>.</p>
<p>Luego, en PowerShell, moverse a esa carpeta:</p>
<pre><code class="language-powershell">cd C:\recursos-instalacion
</code></pre>
<h2>3. Abrir PowerShell como Administrador</h2>
<p>Clic derecho sobre el ícono de PowerShell (o buscarlo en el menú Inicio) y elegir <strong>Ejecutar como administrador</strong>. El script lo exige porque instala software y toca variables de entorno del sistema.</p>
<h2>4. Permitir la ejecución de scripts (una sola vez por máquina)</h2>
<p>Si la máquina nunca corrió un script <code>.ps1</code>, Windows puede bloquearlo. Ejecutar:</p>
<pre><code class="language-powershell">Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
</code></pre>
<p>Esto solo habilita la ejecución para esa ventana de PowerShell, sin cambiar la configuración permanente de la máquina.</p>
<h2>5. Ejecutar el script indicando la ruta de <code>recursos-instalacion</code></h2>
<p>Como ya estás parado dentro de <code>C:\recursos-instalacion</code>, <code>-RecursosPath</code> apunta a esa misma carpeta.</p>
<p><strong>Opción A — instalación normal</strong> (deja todo listo, pero el <code>mvn clean package</code> / <code>mvn cargo:run</code> se corren a mano después):</p>
<pre><code class="language-powershell">.\instalar-entorno-java-web.ps1 -RecursosPath "C:\recursos-instalacion"
</code></pre>
<p><strong>Opción B — instalación + demo automático</strong> (agrega el switch <code>-EjecutarDemo</code> para que, al final, el script compile el proyecto y levante Tomcat automáticamente):</p>
<pre><code class="language-powershell">.\instalar-entorno-java-web.ps1 -RecursosPath "C:\recursos-instalacion" -EjecutarDemo
</code></pre>
<p>Si se omite <code>-RecursosPath</code>, el script usa <code>D:\recursos-instalacion</code> por defecto.</p>
<h2>6. Responder la pregunta de <code>vs_workspace</code></h2>
<p>En algún punto el script va a preguntar dónde crear la carpeta <code>vs_workspace</code>. Escribir una ruta o simplemente presionar <code>Enter</code> para usar <code>Documents</code>. El proyecto <code>demo17</code> se copia adentro de esa carpeta.</p>
<h2>7. Revisar la salida y probar el demo</h2>
<p>Al final el script muestra las versiones de <code>java</code> y <code>mvn</code> detectadas.</p>
<ul>
<li>
<p>Si se usó <strong><code>-EjecutarDemo</code></strong>: Tomcat ya queda corriendo (<code>Ctrl+C</code> para detenerlo). Abrir el navegador en <code>http://localhost:8080/demo</code>.</p>
</li>
<li>
<p>Si <strong>no</strong> se usó <code>-EjecutarDemo</code>: entrar a la carpeta <code>demo17</code> dentro de <code>vs_workspace</code> y correr a mano:</p>
<pre><code class="language-powershell">mvn clean package
mvn cargo:run
</code></pre>
<p>Luego abrir <code>http://localhost:8080/demo</code>.</p>
</li>
</ul>
<h2>Si el puerto 8080 ya está en uso</h2>
<p>Puede pasar si quedó un Tomcat colgado de un intento anterior. Para liberarlo antes de volver a correr <code>mvn cargo:run</code>:</p>
<pre><code class="language-powershell">Get-NetTCPConnection -LocalPort 8080 -State Listen -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }
</code></pre>
<hr>
<h2>Fuentes oficiales (por si hay que actualizar la carpeta)</h2>

Componente | Fuente oficial
-- | --
Apache Maven 3.9.10 | https://maven.apache.org/download.cgi
Apache Tomcat 10.1.x | https://tomcat.apache.org/download-10.cgi
Eclipse Temurin JDK 17 (Windows x64, .msi) | https://adoptium.net/temurin/releases/?version=17&os=windows&arch=x64
Visual Studio Code (instalador de sistema) | https://code.visualstudio.com/download
demo17 | Ya está en este repo: proyectos-teoricos/demo/demo17.zip


<p>Los archivos descargados a veces llegan sin extensión o como <code>.gz</code> — hay que renombrarlos a <code>.vsix</code> antes de ponerlos en la carpeta <code>extensions/</code>.</p>
<hr>
<p>← <a href="Preparaci%C3%B3n-del-entorno-Java-Web">Preparación del entorno Java Web</a> · <a href="Home">🏠 Inicio</a></p></body></html><!--EndFragment-->
</body>
</html>