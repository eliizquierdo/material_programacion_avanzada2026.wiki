En este recorrido, vamos a preparar nuestro entorno de trabajo, configurar las herramientas necesarias y desplegar nuestra primera aplicación web en Java. A medida que avancemos, iremos comprendiendo el propósito de cada paso y cómo se integra en el desarrollo profesional de software.

## 🛠️ Paso 1: Instalamos Visual Studio Code y extensiones para Java Web

### 1.1 Descargamos e instalamos VSCode

* Sitio oficial: [https://code.visualstudio.com/download](https://code.visualstudio.com/download)
* Descargamos la versión adecuada según nuestro sistema operativo.
* Instalamos el ejecutable.

### 1.2 Instalamos extensiones necesarias

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/1.png?raw=true" alt="Instalación de extensiones en VSCode" width="150">            
</p>

Desde la barra lateral izquierda de VSCode, hacemos clic en el ícono de **Extensiones**.

Buscamos e instalamos:

* `Extension Pack for Java`
* `JSP Language Support`
* `MySQL` *(opcional, si vamos a trabajar con bases de datos)*
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/2.png?raw=true" alt="Extensiones de VSCode" >
</p>

> 💡 Para instalar una extensión, se busca en el marketplace (1) y una vez encontrada se presiona Install (2).
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/3.png?raw=true" alt="Instalar extensiones de VSCode" width="500" >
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
>💡[¿Qué es Apache Maven?](https://docs.google.com/document/d/1nxoSGSByStvB1fHXOYNPDT2TPj8OBtq_aj38_ixlaa0/edit?usp=sharing)
---

## 🧹 Paso 4: Configuramos las variables de entorno de Java y Maven

1. Vamos a **Inicio > Variables de entorno** o clic derecho sobre **Mi Equipo > Propiedades**

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/7.png?raw=true" alt="Variables de entorno" width="400">            
</p>

2. Creamos una variable del sistema para JAVA:

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/8.png?raw=true" alt="JAVA_HOME" width="500">            
</p>

3. Verificamos desde la terminal (Tecla windows + R, abrimos la terminal escribiendo **cmd**):

   ```bash
   java -version
   javac -version
   ``` 
4. creamos una variable del sistema para MAVEN:

  <p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/9.png?raw=true" alt="MAVEN_HOME" width="500">            
</p>

5. Editamos la variable `Path`:

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/11.png?raw=true" alt="PATH " width="500">            
</p>

 y agregamos:

   ```
   %JAVA_HOME%\bin
    y
   %MAVEN_HOME%\bin
   ```
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/12_1.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/12_2.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

6. Verificamos:

   ```bash
   mvn -version
   ```
> 💡Reiniciar la maquina si no se reconocen las versiones de java y maven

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
### 5.1 Iniciamos el servidor Tomcat

Ejecutamos: 

```bat
C:\tomcat7\bin\startup.bat
```

Verificamos en el navegador:

```html
http://localhost:8080
```
<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/4.png?raw=true" alt="Página de Inicio de Tomcat" width="500">
</p>

---

# PROBAMOS EJECUTAR EL PROYECTO DEMO

### 🚀 Paso 1: Abrimos la carpeta del proyecto demo

---

### 🧪 Paso 2: Desplegamos el proyecto a Tomcat

Desde la terminal, dentro del proyecto, ejecutamos:

```bash
mvn clean package
mvn tomcat7:run
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/5.png?raw=true" alt="Proyecto demo desplegado en el navegador" >
</p>


Verificamos en el navegador: 

```html
 http://localhost:8080/demo
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material-prog2-respaldo/blob/main/S3-1/6.png?raw=true" alt="Proyecto demo desplegado en el navegador" >
</p>


[Si el proyecto no se abre en el navegador seguir aquí, ESTO ES solo para la 422](https://github.com/eliizquierdo/material-programacion-avanzada/wiki/S3.5%E2%80%90-Anexo1%E2%80%90-Configuraci%C3%B3n-extra)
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