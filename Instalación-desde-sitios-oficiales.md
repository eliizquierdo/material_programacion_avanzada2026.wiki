## 🛠️ Paso 1: Instalamos Visual Studio Code y extensiones para Java Web

### 1.1 Descargamos e instalamos VSCode

* Sitio oficial: [https://code.visualstudio.com/download](https://code.visualstudio.com/download)
* Descargamos la versión adecuada según nuestro sistema operativo.
* Instalamos el ejecutable.

### 1.2 Instalamos extensiones necesarias

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/1.png?raw=true" alt="Instalación de extensiones en VSCode" width="150">            
</p>

Desde la barra lateral izquierda de VSCode, hacemos clic en el ícono de **Extensiones**.

Buscamos e instalamos:

* `Extension Pack for Java`
* `JSP Language Support` *(opcional, mejora el resaltado de sintaxis y autocompletado en los .jsp)*
* `MySQL` *(opcional, si vamos a trabajar con bases de datos)*
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/2.png?raw=true" alt="Extensiones de VSCode" >
</p>

> 💡 Para instalar una extensión, se busca en el marketplace (1) y una vez encontrada se presiona Install (2).
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/3.png?raw=true" alt="Instalar extensiones de VSCode" width="500" >
</p>

---

## ✅ Paso 2: Instalamos el JDK 17
>⚠️ Si en nuestra maquina está instalada alguna versión del JDK se puede dejar, de todas maneras tiene que estar la versión 17.
1. Vamos por ejemplo al sitio : [https://www.azul.com](https://www.azul.com/downloads/?version=java-17-lts&package=jdk#zulu)
2. Seleccionamos **JDK 17**, el sistema operativo que tengamos y descargamos el instalador.
3. Instalamos y tomamos nota de la ruta, por ejemplo en Windows es: C:\Program Files\Zulu\zulu-17

---

## ⚙️ Paso 3: Instalamos Apache Maven

1. Vamos a: [https://maven.apache.org/download.cgi](https://maven.apache.org/download.cgi)
2. Descargamos el ZIP bajo la sección **Binary zip archive**.
3. Lo descomprimimos, por ejemplo en Windows:C:\Program Files\Apache\Maven

---

## 🧹 Paso 4: Configuramos las variables de entorno de Java y Maven

1. Vamos a **Inicio > Variables de entorno** o clic derecho sobre **Mi Equipo > Propiedades**

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/7.png?raw=true" alt="Variables de entorno" width="400">            
</p>

2. Creamos una variable del sistema para JAVA:

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/8.png?raw=true" alt="JAVA_HOME" width="500">            
</p>

3. Verificamos desde la terminal (Tecla windows + R, abrimos la terminal escribiendo **cmd**):

```bash
   java -version
   javac -version
``` 
4. creamos una variable del sistema para MAVEN:

  <p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/9.png?raw=true" alt="MAVEN_HOME" width="500">            
</p>

5. Editamos la variable `Path`:

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/11.png?raw=true" alt="PATH " width="500">            
</p>

Agregamos: 
```bash
%JAVA_HOME%\bin
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_1.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

Agregamos: 
```bash
%MAVEN_HOME%\bin
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/12_2.png?raw=true" alt="PATH DE JAVA_HOME Y MAVEN" width="500">            
</p>

6. Verificamos  desde la terminal:

```bash
   java -version
   mvn -version
```

  <p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/java-version.png?raw=true" alt="java-version" width="500">            
</p>

> 💡Reiniciar la maquina si no se reconocen las versiones de java y maven

---

## 🐱 Paso 5: Instalamos y configuramos Tomcat 10

1. Vamos al sitio: [https://archive.apache.org/dist/tomcat/tomcat-10/](https://archive.apache.org/dist/tomcat/tomcat-10/)
2. Entramos a la versión `v10.1.57` → `bin/`
3. Descargamos:apache-tomcat-10.1.57-windows-x64.zip

4. Lo descomprimimos en:C:\tomcat10

### 5.1 (OPCIONAL) Iniciamos el servidor Tomcat

Ejecutamos  desde la terminal: 

```bat
C:\tomcat10\bin\startup.bat
```

Verificamos en el navegador:

```html
http://localhost:8080
```

---

# PROBAMOS EJECUTAR EL PROYECTO DEMO

### 🚀 Paso 1: Abrimos la carpeta del proyecto demo

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/13.png?raw=true" alt="Abrir Carpeta"width="200" >
</p>



---

### 🧪 Paso 2: Desplegamos el proyecto a Tomcat

Desde la terminal, dentro del proyecto, ejecutamos  **(Ctrl+ñ para visualizarla si no está visible)**:

```bash
mvn clean package
mvn cargo:run
```

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/14.png?raw=true" alt="Terminal integrada en VS Code" >
</p>

### 🌐Paso 3:Verificamos en el navegador

```html
 http://localhost:8080/demo
```
<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/6.png?raw=true" alt="Despliegue en el navegador" >
</p>

Si aparece esta ventana es porque todo salió ok.
🎉 ¡Listo! Ahora contamos con un entorno de desarrollo Java Web completo, integrado con VSCode, Maven y Tomcat 10.

---

## 🐬 Paso 6: Instalamos MySQL Server

Antes de instalar, verificamos si ya lo tenemos desde la terminal:
mysql --version

Si no reconoce el comando, no está instalado. Para instalarlo:

Vamos al sitio oficial: https://dev.mysql.com/downloads/mysql/
Elegimos la versión 8.4 LTS (evitar las de "Innovation" 9.x)
Seleccionamos el instalador MSI para Windows (64-bit)
Si pide iniciar sesión en Oracle, hacemos clic en "No thanks, just start my download"
Ejecutamos el instalador, elegimos Server only (o Custom si también queremos Workbench)
Configuramos el puerto (3306 por defecto) y anotamos la contraseña de root

⚠️ Si al conectar desde MySQL Workbench aparece una advertencia de "Connection Warning" mencionando una versión 9.x, no es un error — solo indica que la versión instalada no es la LTS recomendada. Se puede continuar igual, o reinstalar la 8.4 LTS para evitar el aviso.


---

[🏠 Inicio](Home)