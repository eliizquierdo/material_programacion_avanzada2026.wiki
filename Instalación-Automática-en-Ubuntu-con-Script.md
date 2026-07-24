# Instalación Automática con Script (Ubuntu)

Guía paso a paso para dejar el entorno Java Web (JDK 17 + Maven + Tomcat + VS Code) listo en una máquina **Ubuntu** usando el script `instalar-entorno-java-web-ubuntu.sh`, en vez de instalar todo a mano. Es el equivalente para Ubuntu de [Instalación Automática con Script](Instalacion-Automatica-Script) (Windows).

📄 **Script:** [`instalar-entorno-java-web-ubuntu.sh`](https://drive.google.com/file/d/1gPr2A8I3pKrr7YgEuULYHj3YGxPaJztf/view?usp=drive_link)

📦 **Carpeta de recursos (pesada, no está en el repo):** [Descargar desde Google Drive](https://drive.google.com/drive/folders/1_KowRoQBbpR0bPqQt3l7EtpsBgWSM30o?usp=drive_link)

---

## 1. Preparar la carpeta `recursos-instalacion-ubuntu`

Armar esa carpeta (en el USB o la red) con todo junto, incluyendo el script:

- `apache-maven-3.9.10/` (la misma que en Windows)
- `apache-tomcat-10.1.x/` (la misma que en Windows)
- El `.tar.gz` del JDK 17 (Eclipse Temurin, Linux x64)
- `code_*.deb` (instalador oficial de VS Code para Debian/Ubuntu)
- La carpeta `extensions/` con los `.vsix` (los mismos que en Windows)
- La carpeta `demo17/` ya descomprimida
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

A diferencia de Windows, acá no hace falta abrir una terminal "elevada" aparte — alcanza con anteponer `sudo` al comando. Como ya estás parado dentro de `~/recursos-instalacion-ubuntu`, `--recursos` apunta a esa misma carpeta.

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
| `demo17` | Ya está en este repo: [`proyectos-teoricos/demo/demo17.zip`](../blob/main/proyectos-teoricos/demo/demo17.zip) |

### Extensiones de VS Code (`.vsix`)

Mismos `.vsix` que en Windows — no cambian entre sistemas operativos:

| Extensión | Link de descarga |
|---|---|
| Language Support for Java (Red Hat) | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/redhat/vsextensions/java/1.55.2026060409/vspackage?targetPlatform=linux-x64` |
| Debugger for Java | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-debug/latest/vspackage` |
| JSP Language Support | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/samuel-weinhardt/vsextensions/vscode-jsp-lang/latest/vspackage` |
| Database Client JDBC | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/cweijan/vsextensions/dbclient-jdbc/latest/vspackage` |
| MySQL (cweijan) | `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/cweijan/vsextensions/vscode-mysql-client2/latest/vspackage` |

> ⚠️ El link de `redhat.java` usa un número de versión fijo (`1.55.2026060409`) en vez de `latest`, porque la API del marketplace no combina el alias `latest` con `?targetPlatform=`. Cuando haya que actualizarlo, buscar la versión actual en su [página del marketplace](https://marketplace.visualstudio.com/items?itemName=redhat.java) y reemplazarla ahí.

Los archivos descargados a veces llegan sin extensión o como `.gz` — hay que renombrarlos a `.vsix` antes de ponerlos en la carpeta `extensions/`.

---

← [Instalación Automática con Script (Windows)](Instalacion-Automatica-Script) · [🏠 Inicio](Home)
