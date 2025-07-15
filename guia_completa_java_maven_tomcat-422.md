
# Guía completa paso a paso para configurar Java, Maven y Tomcat en Windows

## ✅ Paso 1: Instalar el JDK

1. Copiar en Descargas si no está, el archivo **zulu8.86.0.25-ca-jdk8.0.452-win_x64**

2. Instalarlo, haciendo doble clic y siguiendo los pasos

3. Anotar la ruta de instalación, por ejemplo:
   - `C:\Program Files\zulu8\jdk-8`

---

## ⚙️ Paso 2: Configurar las variables de entorno para Java

1. Clic derecho sobre **Este Equipo** > Propiedades
Buscar Variables de entorno.
2. Crear una nueva variable del sistema:
   - **Nombre:** `JAVA_HOME`
   - **Valor:** `C:\Program Files\zulu8\jdk-8`

3. Editar la variable `Path` y agregar:
   - `%JAVA_HOME%\bin`

4. Verificar en una terminal nueva (tecla windows + R, ejecutar cmd):
   ```bash
   java -version
   javac -version
   ```
5. Si dice la versión seguimos adelante
---

## ⬇️ Paso 3: Instalar Apache Maven

1. Fijarse si en el disco C: hay una carpeta que se llama **Apache Maven**, si no está copiarla ahí
2. Crear una variable del sistema:
   - **Nombre:** `MAVEN_HOME`
   - **Valor:** `C:\Apache\Maven\apache-maven-3.x.x`

5. Editar la variable `Path` y agregar:
   - `%MAVEN_HOME%\bin`

6. Verificar con en una terminal:
   ```bash
   mvn -version
   ```
7. Si aparece la versión seguir, sino reiniciar la maquina y probar nuevamente
---

## 🐱‍🏍 Paso 4: Instalar y configurar Tomcat 7

1. Fijarse si en el disco C: hay una carpeta que se llama **Apache Tomcat**, si no está, copiarla ahí
   - `C:\tomcat7`

2. Ir a `C:\tomcat7\conf\tomcat-users.xml` y reemplazar su contenido por:

```xml
<tomcat-users xmlns="http://tomcat.apache.org/xml"
              xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
              xsi:schemaLocation="http://tomcat.apache.org/xml tomcat-users.xsd"
              version="1.0">

  <!-- Roles -->
  <role rolename="manager-gui"/>
  <role rolename="manager-script"/>

  <!-- Usuario para acceder a la interfaz del Manager Web -->
  <user username="admin" password="admin123" roles="manager-gui"/>

  <!-- Usuario exclusivo para deploy con Maven (no debe tener manager-gui) -->
  <user username="deploy" password="deploy123" roles="manager-script"/>

</tomcat-users>

```

3. Ejecutar Tomcat:
   ```bat
   C:\tomcat7\bin\startup.bat
   ```

4. Comprobar en el navegador:
   - http://localhost:8080

   - Si aparece una página está bien

---

## 🔐 Paso 5: Crear `settings.xml` para Maven

1. Crear la carpeta .m2 en la cuenta del estudiante
2. Dentro, crear un archivo llamado `settings.xml`. con el siguiente contenido

```xml
<settings>
  <servers>
    <server>
      <id>TomcatServer</id>
      <username>deploy</username>
      <password>deploy123</password>
    </server>
  </servers>
</settings>
```
---
