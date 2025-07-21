
# Pasos extras de configuración


## 🐱‍🏍 Paso 1: Configurar Tomcat 7

1. Ir a `C:\tomcat7\conf\tomcat-users.xml` y reemplazar su contenido por:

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

2. Ejecutar Tomcat:
   ```bat
   C:\tomcat7\bin\startup.bat
   ```

3. Comprobar en el navegador:
   - http://localhost:8080

   - Si aparece una página está bien

---

## 🔐 Paso 2: Crear `settings.xml` para Maven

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
