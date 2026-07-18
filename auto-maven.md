# 🧠 Autoevaluación — Maven

Responde cada pregunta antes de ver la respuesta.

---

### Pregunta 1
¿Cuál es la función principal de Maven en un proyecto Java?

- A) Ejecutar el servidor web Tomcat
- B) Automatizar la compilación y gestionar las dependencias del proyecto
- C) Diseñar la interfaz gráfica del usuario
- D) Conectar la aplicación con la base de datos

<details>
<summary>Ver respuesta</summary>

✅ **B) Automatizar la compilación y gestionar las dependencias del proyecto**

💡 Maven permite declarar las librerías necesarias en `pom.xml` y se encarga de descargarlas, compilar el proyecto, empaquetarlo y desplegarlo.
</details>

---

### Pregunta 2
¿Cómo se llama el archivo central de configuración de Maven?

- A) build.gradle
- B) settings.xml
- C) pom.xml
- D) maven.config

<details>
<summary>Ver respuesta</summary>

✅ **C) pom.xml**

💡 El `pom.xml` (Project Object Model) es el corazón del proyecto Maven. Contiene el `groupId`, `artifactId`, `version`, las dependencias y los plugins.
</details>

---

### Pregunta 3
¿En qué carpeta se colocan los archivos web (JSP, HTML) en un proyecto Maven web?

- A) `/src/main/java`
- B) `/src/test`
- C) `/src/main/webapp`
- D) `/target`

<details>
<summary>Ver respuesta</summary>

✅ **C) `/src/main/webapp`**

💡 La estructura estándar de Maven separa el código Java (`/src/main/java`) de los recursos web como JSP y HTML (`/src/main/webapp`).
</details>

---

### Pregunta 4
¿Cuál es la ventaja de declarar dependencias en el `pom.xml` en comparación con agregar JARs manualmente?

- A) Los JARs manuales son más rápidos de configurar
- B) Maven descarga y gestiona las versiones automáticamente, evitando inconsistencias
- C) Con `pom.xml` no se necesita conexión a internet
- D) Los JARs manuales se comprimen solos al compilar

<details>
<summary>Ver respuesta</summary>

✅ **B) Maven descarga y gestiona las versiones automáticamente, evitando inconsistencias**

💡 Con Maven solo declaras la dependencia con su versión; Maven la descarga del repositorio central. Con JARs manuales, tienes que buscarlos, copiarlos y gestionar versiones a mano.
</details>

---

### Pregunta 5
¿Qué comando de Maven compila el proyecto y genera el archivo `.war`?

- A) `mvn start`
- B) `mvn deploy`
- C) `mvn clean package`
- D) `mvn run`

<details>
<summary>Ver respuesta</summary>

✅ **C) `mvn clean package`**

💡 `clean` elimina los archivos compilados anteriores y `package` compila el código y empaqueta el proyecto en un archivo `.war` (Web Application Archive) listo para desplegar.
</details>

---

### Pregunta 6
¿Qué comando se usa para levantar Tomcat desde Maven con el plugin configurado?

- A) `mvn tomcat:start`
- B) `mvn cargo:run`
- C) `mvn server:deploy`
- D) `mvn web:start`

<details>
<summary>Ver respuesta</summary>

✅ **B) `mvn cargo:run`**

💡 El plugin `cargo-maven3-plugin` declarado en el `pom.xml` permite desplegar el proyecto en el Tomcat 10.1 instalado con este comando.
</details>

💡 El plugin `tomcat7-maven-plugin` declarado en el `pom.xml` permite levantar un Tomcat embebido con este comando, sin necesidad de instalarlo por separado.
</details>

---

### Pregunta 7
¿Qué plantilla de Maven se usa para crear un proyecto web Java?

- A) `maven-archetype-quickstart`
- B) `maven-archetype-ejb`
- C) `maven-archetype-webapp`
- D) `maven-archetype-servlet`

<details>
<summary>Ver respuesta</summary>

✅ **C) `maven-archetype-webapp`**

💡 El archetype `maven-archetype-webapp` genera la estructura estándar de un proyecto web Maven, incluyendo la carpeta `webapp`, el `web.xml` básico y el `pom.xml` preconfigurado.
</details>

---

### Pregunta 8
¿Qué indica el atributo `scope` con valor `provided` en una dependencia del `pom.xml`?

- A) La dependencia se incluye en el `.war` final
- B) La dependencia solo se usa en los tests
- C) La dependencia la provee el servidor (Tomcat) en tiempo de ejecución, no se incluye en el `.war`
- D) La dependencia se descarga pero no se compila

<details>
<summary>Ver respuesta</summary>

✅ **C) La dependencia la provee el servidor (Tomcat) en tiempo de ejecución, no se incluye en el `.war`**

💡 La Servlet API tiene `scope=provided` porque Tomcat ya la incluye. Si se pusiera en el `.war`, habría conflictos de versiones entre la del proyecto y la del servidor.
</details>

---

🏠 [Volver al índice](Home)


---

← [Volver a Introducción a Maven](Introducción-a-Maven) · [🏠 Inicio](Home)
