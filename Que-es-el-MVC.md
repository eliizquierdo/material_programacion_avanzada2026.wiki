## ¿Qué es el Patrón Modelo-Vista-Controlador?(1)

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema2-mvc/3.2.1.png?raw=true" alt="Modelo Vista Controlador" width="600">            
</p>
MVC es un patrón de arquitectura de software, es decir, cómo se organizan los componentes de un sistema, es uno de los más usados en la historia del desarrollo de software.
Este patrón se encarga de dividir una aplicación en 3 partes: el modelo, el controlador y la vista.


## ¿Qué significa Modelo-Vista-Controlador? 

Comencemos por la más sencilla, la vista. En pocas palabras, es lo que el usuario ve, los datos de salida. Es lo que se ve en la pantalla.
El modelo, por su parte, es la información que se procesa para mostrarse en la pantalla mientras que el controlador es la lógica de negocios que manipula los datos, los transforma y los muestra en la pantalla.
Ejemplo 1: pensemos en una página web. El usuario ve la vista (la página web) e interactúa con la vista, por ejemplo, completa un login escribiendo usuario y contraseña. El controlador es quien procesa esa lógica y se comunica con el modelo, que tiene los datos para saber si el usuario y contraseña son correctos o no. De ser correcto, manda la información de regreso a la vista y esta se actualiza diciéndole al usuario: bienvenido.


Para profundizar mirar el siguiente [video](https://www.youtube.com/watch?v=BR49RZ2sE4E)

(1)[Extraído de AQUÍ](https://ed.team/blog/que-es-el-modelo-vista-controlador-162d57d8-c75f-4ff8-a10b-82da4980f1a6)


> 📌 **Nota:** La definición anterior (extraída de ed.team) asigna la lógica de negocio al Controlador. En la teoría MVC clásica, esa lógica vive en el **Modelo**. En nuestra implementación sin capa de servicios separada, la ponemos en el **Controlador** por simplicidad — es una decisión didáctica, no la definición canónica del patrón.

## Estructura general de un proyecto MVC

En este tutorial, las clases y páginas se organizan siguiendo el patrón **MVC (Modelo-Vista-Controlador)**, separando:

- **Modelo:** clases que representan los datos y la lógica de acceso a base de datos.
- **Vista:** las páginas JSP que muestran la información al usuario.
- **Controlador:** los servlets que coordinan la lógica entre vista y modelo.

Por lo que la estructura general será como la imagen.

<p align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte2-java-web/tema2-mvc/3.2.2.png?raw=true" alt="Estructura Modelo Vista Controlador" width="300">            
</p>

---

### 🛑 CUIDADO al armar la estructura

- Esto es una **📁 Folder (Carpeta)**
- Esto es un **📦 Package (paquete)**

---

### 📊 Cuadro comparativo: Folder vs Package en Java

| 🔍 **Característica**      | **📁 Folder (Carpeta)**                              | **📦 Package (Paquete)**                                        |
|---------------------------|-----------------------------------------------------|----------------------------------------------------------------|
| **Naturaleza**            | Física (estructura del sistema de archivos)          | Lógica (estructura interna del lenguaje Java)                   |
| **Ubicación**             | En el disco o proyecto (ej. `src/main/java/modelo/`) | Declarada dentro del archivo Java (ej. `package modelo;`)       |
| **Requerido por Java**    | No necesariamente                                   | Sí, para mantener organización lógica y modularidad             |
| **Impacta en la compilación** | No                                              | Sí, el compilador usa el nombre del paquete para ubicar clases   |

---

### 💡ATENCIÓN: Cómo crear un **package** de Java en VS Code

   #### **1. Abrir el proyecto en VS Code**
   Abre tu proyecto Java (por ejemplo, un proyecto Maven con la carpeta `src/main/java`).

   #### **2. Ir a la carpeta `src/main/java`**
   En el **Explorador de Archivos** de VS Code (barra lateral izquierda), busca:
   src/
   main/
   java/

   Aquí es donde deben estar tus **packages**.

   #### **3. Crear un package**

   1. Haz clic derecho sobre la carpeta `java` → **New Folder**.
   2. Nombra la carpeta con el **nombre del package** en formato de puntos convertido a carpetas:
      - Si quieres `package modelo.dao;`
      - Debes crear:
        ```
        java/modelo/dao/
        ```
   3. Dentro de esa carpeta crea tu clase Java (por ejemplo, `PersonaDAO.java`).
   4. En la primera línea del archivo coloca:
      ```java
      package modelo.dao;
      ```

---

## 📋 Palabras clave

`MVC` · `Modelo-Vista-Controlador` · `Servlet` · `JSP` · `DAO` · `VO` · `package` · `folder` · `separación de responsabilidades` · `arquitectura` · `controlador` · `vista` · `modelo`

---

🧠 **[Autoevaluación — Patrón MVC](auto-mvc)**


---

← [HTTP Sessions](HTTP-Sessions) · [🏠 Inicio](Home) · [MINI-CRUD: Ejemplo completo →](Ejemplo-de-proyecto-basico-con-MVC)
