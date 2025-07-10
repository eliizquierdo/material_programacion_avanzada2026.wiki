En este recorrido, vamos a preparar nuestro entorno de trabajo, configurar las herramientas necesarias y desplegar nuestra primera aplicación web en Java. A medida que avancemos, iremos comprendiendo el propósito de cada paso y cómo se integra en el desarrollo profesional de software.

## 🛠️ Paso 1: Instalamos Visual Studio Code y extensiones para Java Web

### 1.1 Descargamos e instalamos VSCode

* Sitio oficial: [https://code.visualstudio.com/download](https://code.visualstudio.com/download)
* Descargamos la versión adecuada según nuestro sistema operativo.
* Instalamos el ejecutable.

### 1.2 Instalamos extensiones necesarias

<p align="center">
<<<<<<< HEAD
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/1.png?raw=true" alt="Instalación de extensiones en VSCode" width="150">
=======
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/1.png" alt="Instalación de extensiones en VSCode" width="150">
>>>>>>> 4f1673dd9ad3c565aab90c768c8082c224b9e0c8
            
</p>
Desde la barra lateral izquierda de VSCode, hacemos clic en el ícono de **Extensiones**.

Buscamos e instalamos:

* `Extension Pack for Java`
* `JSP Language Support`
* `MySQL` *(opcional, si vamos a trabajar con bases de datos)*
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S1/2.png?raw=true" alt="Extensiones de VSCode" >
</p>

> 💡 Para instalar una extensión, se busca en el marketplace (1) y una vez encontrada se presiona Install (2).
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S1/3.png?raw=true" alt="Instalar extensiones de VSCode" width="500" >
</p>

---

## ✅ Paso 2: Instalamos el JDK 8
>⚠️ Si en nuestra maquina está instalada alguna versión del JDK se puede dejar, de todas maneras tiene que estar la versión 8.
1. Vamos al sitio oficial: [https://adoptium.net/es](https://adoptium.net/es)
2. Seleccionamos **JDK 8** y descargamos el instalador.
3. Instalamos y tomamos nota de la ruta, por ejemplo:

   ```
   C:\Program Files\Eclipse Adoptium\jdk-8
   ```

---

## ⚙️ Paso 3: Instalamos Apache Maven

1. Vamos a: [https://maven.apache.org/download.cgi](https://maven.apache.org/download.cgi)
2. Descargamos el ZIP bajo la sección **Binary zip archive**.
3. Lo descomprimimos en, por ejemplo:

   ```
   C:\Program Files\Apache\Maven
   ```

---

## 🧹 Paso 4: Configuramos las variables de entorno de Java y Maven

### 4.1 Variables para Java

1. Vamos a **Inicio > Variables de entorno**.
2. Creamos una variable del sistema:

   * **Nombre:** `JAVA_HOME`
   * **Valor:**

     ```
     C:\Program Files\Eclipse Adoptium\jdk-8
     ```
3. Editamos la variable `Path` y agregamos:

   ```
   %JAVA_HOME%\bin
   ```
4. Verificamos desde la terminal:

   ```bash
   java -version
   javac -version
   ```

### 4.2 Variables para Maven

5. Creamos otra variable del sistema:

   * **Nombre:** `MAVEN_HOME`
   * **Valor:**

     ```
     C:\Program Files\Apache\Maven\apache-maven-3.x.x
     ```
6. Editamos nuevamente `Path` y agregamos:

   ```
   %MAVEN_HOME%\bin
   ```
7. Verificamos:

   ```bash
   mvn -version
   ```

---

## 🐱 Paso 5: Instalamos y configuramos Tomcat 7

1. Vamos al sitio: [https://archive.apache.org/dist/tomcat/tomcat-7/](https://archive.apache.org/dist/tomcat/tomcat-7/)
2. Entramos a la versión `v7.0.109` → `bin/`
3. Descargamos:

   ```
   apache-tomcat-7.0.109-windows-x64.zip
   ```
4. Lo descomprimimos en:

   ```
   C:\tomcat7
   ```

### 5.1 Configuramos los usuarios en `tomcat-users.xml`

Ubicamos el archivo:

```
C:\tomcat7\conf\tomcat-users.xml
```

Reemplazamos su contenido con:

```xml
<tomcat-users xmlns="http://tomcat.apache.org/xml"
              xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
              xsi:schemaLocation="http://tomcat.apache.org/xml tomcat-users.xsd"
              version="1.0">
  <role rolename="manager-script"/>
  <user username="admin" password="admin123" roles="manager-script"/>
</tomcat-users>
```

### 5.2 Iniciamos el servidor Tomcat

Ejecutamos:

```bat
C:\tomcat7\bin\startup.bat
```

Verificamos en el navegador:

```
http://localhost:8080
```
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S1/4.png?raw=true" alt="Página de Inicio de Tomcat" width="500">
</p>
---

## 🔐 Paso 6: Creamos archivo `settings.xml` para Maven

1. Vamos a la carpeta:

   ```
   C:\Users\TuUsuario\
   ```
2. Creamos una carpeta llamada:

   ```
   .m2
   ```
3. Dentro de ella, creamos el archivo `settings.xml` con este contenido:

```xml
<settings>
  <servers>
    <server>
      <id>TomcatServer</id>
      <username>admin</username>
      <password>admin123</password>
    </server>
  </servers>
</settings>
```

---

## 🚀 Paso 7: Configuramos el plugin Tomcat en `pom.xml`

Dentro del archivo `pom.xml`, agregamos este plugin en el bloque `<build>`:

```xml
<plugins>
  <plugin>
    <groupId>org.apache.tomcat.maven</groupId>
    <artifactId>tomcat7-maven-plugin</artifactId>
    <version>2.2</version>
    <configuration>
      <url>http://localhost:8080/manager/text</url>
      <server>TomcatServer</server>
      <path>/demo</path>
    </configuration>
  </plugin>
</plugins>
```

---

## 🧪 Paso 8: Desplegamos el proyecto a Tomcat

Desde la terminal, dentro del proyecto, ejecutamos:

```bash
mvn clean package
mvn tomcat7:deploy
```

Verificamos en el navegador:

```
http://localhost:8080/demo
```

---

## 📜 Comandos útiles de Maven

| Comando              | Descripción                                        |
| -------------------- | -------------------------------------------------- |
| `mvn clean`          | Elimina archivos de compilación previos            |
| `mvn compile`        | Compila el código fuente                           |
| `mvn package`        | Genera un `.war` (Web Application Archive)         |
| `mvn tomcat7:run`    | Ejecuta Tomcat embebido desde Maven                |
| `mvn tomcat7:deploy` | Despliega la app en el servidor Tomcat configurado |

---

🎉 ¡Listo! Ahora contamos con un entorno de desarrollo Java Web completo, integrado con VSCode, Maven y Tomcat 7.

📦 Proyecto de ejemplo:
[Descargar Demo](https://drive.google.com/file/d/1h1vHeaP-RL9eM4NgprmJDHNA0ARyWnI7/view?usp=sharing) 