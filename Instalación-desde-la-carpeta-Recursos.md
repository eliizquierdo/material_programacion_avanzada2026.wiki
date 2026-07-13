# 🚀 Pasos para instalar desde Recursos

> ⚠️ **Advertencia:** Esta guía es válida únicamente para **Windows 11**.  
En caso de utilizar otro sistema operativo, consulta las páginas sugeridas aquí:  
👉 [Preparación del entorno](https://github.com/eliizquierdo/material_programacion_avanzada2026/wiki/S3.1.1%E2%80%90Preparaci%C3%B3n-del-entorno)


📂 **Carpeta Recursos disponible en GitHub:**  
👉 [Acceder a Recursos](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/Recursos)

---

## 🛠️ Paso 1: Instalar Visual Studio Code y extensiones para Java Web

### 1.1 Descargar e instalar VS Code
- Sitio oficial: [https://code.visualstudio.com/download](https://code.visualstudio.com/download)  
- Descargar la versión adecuada según el sistema operativo.  
- Instalar el ejecutable.  

### 1.2 Instalar extensiones necesarias
Desde la barra lateral izquierda de VS Code, hacer clic en el ícono de **Extensiones**.

Buscar e instalar:  
- `Extension Pack for Java`  
- `JSP Language Support`  
- `MySQL` *(opcional, si se trabajará con bases de datos)*  

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/2.png?raw=true" alt="Extensiones de VSCode" >
</p>

> 💡 Para instalar una extensión: se busca en el marketplace (1) y luego se presiona **Install** (2).

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/3.png?raw=true" alt="Instalar extensiones de VSCode" width="500" >
</p>

---

## 📂 Paso 2: Copiar carpetas necesarias

Desde la carpeta [Recursos](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/Recursos):

- Copiar **`apache-maven-3.9.10`** y **`apache-tomcat-7.0.109`** en `C:\`.

---

## ☕ Paso 3: Instalar JDK 1.8 (si no está instalado)

En la carpeta [Recursos](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/Recursos) se encuentra el instalador:

- Copiar el archivo **`zulu8.86.0.25-ca-jdk8.0.452-win_x64`** al Escritorio.  
- Ejecutarlo e instalar normalmente.

---

## 📁 Paso 4: Copiar el workspace

- Copiar la carpeta **`vs_workspace`** (disponible en [Recursos](https://github.com/eliizquierdo/material_programacion_avanzada2026/tree/main/Recursos)) a **Documentos**.

---

## 🧹 Paso 5: Configurar variables de entorno de Java y Maven

1. Ir a **Inicio > Variables de entorno** o clic derecho sobre **Mi Equipo > Propiedades**.  

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/7.png?raw=true" alt="Variables de entorno" width="400">            
</p>

2. Crear una variable del sistema para **JAVA_HOME**.  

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

 y agregamos:

   ```
   %JAVA_HOME%\bin
    y
   %MAVEN_HOME%\bin
   ```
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

## 💻 Paso 6: Probar en VS Code ejecutar el proyecto DEMO

###  1: Abrimos la carpeta del proyecto demo

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/preparacion-entorno-java-web/13.png?raw=true" alt="Abrir Carpeta"width="200" >
</p>


### 2: Desplegamos el proyecto a Tomcat

Desde la terminal, dentro del proyecto, ejecutamos  **(Ctrl+ñ para visualizarla si no está visible)**:

```bash
mvn clean package
mvn tomcat7:run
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
🎉 ¡Listo! Ahora contamos con un entorno de desarrollo Java Web completo, integrado con VSCode, Maven y Tomcat 7.


---



---

[🏠 Inicio](Home)
