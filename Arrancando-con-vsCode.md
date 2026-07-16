
<html>
<body>
<!--StartFragment--><html><head></head><body><p>Esta guía está diseñada para facilitar la transición hacia <strong>Visual Studio Code (VS Code)</strong>, optimizando el entorno de desarrollo para los cursos de programación avanzada.</p>
<hr>
<h2>1. Instalación y Preparación del Entorno</h2>
<p>A diferencia de IDEs como NetBeans o Eclipse, VS Code funciona mediante extensiones. Es necesario asegurarse de tener los siguientes componentes:</p>
<ol>
<li><strong>Descargar VS Code:</strong> El instalador oficial se puede obtener desde <a href="https://code.visualstudio.com/">code.visualstudio.com</a>.</li>
</ol>
<h2>Instalación de Extensión Java en Visual Studio Code</h2>
<hr>
&lt;div align="center"&gt;
  &lt;img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/1.png?raw=true" alt="Opciones de instalación de VSCode for Java" width="50%"&gt;
&lt;/div&gt;
<p>Para trabajar con el lenguaje de programación Java en Visual Studio Code, tenemos dos opciones de instalación:</p>
<ol>
<li><strong>Descarga de la versión de Visual Studio Code for Java</strong>, la cual contiene los elementos necesarios y recomendados para trabajar con este lenguaje. Dicho instalador está disponible para Windows y para MacOS.</li>
</ol>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/2.png?raw=true" alt="Página de descarga de VSCode for Java"></p>
<ol start="2">
<li><strong>Si ya tiene instalado el Visual Studio Code anteriormente</strong>, puede instalar el <strong>Java Extension Pack</strong> que contiene las extensiones recomendadas para el trabajo con Java.</li>
</ol>
<hr>
<p>En este documento se ilustra el proceso de instalación de la <strong>opción número 2</strong>.</p>
<h2>Java Extension Pack</h2>
<p>Java Extension Pack está compuesta por varias extensiones que se han identificado como las necesarias para la gestión de proyectos Java:</p>
<ul>
<li><strong>Soporte del Lenguaje Java™ por Red Hat</strong>
<ul>
<li>Navegación de código</li>
<li>Autocompletado</li>
<li>Refactoring</li>
<li>Atajos de código</li>
</ul>
</li>
<li><strong>Debugger para Java</strong>
<ul>
<li>Debugging</li>
</ul>
</li>
<li><strong>Java Test Runner</strong>
<ul>
<li>Ejecución y depuración de casos de prueba JUnit/TestNG</li>
</ul>
</li>
<li><strong>Maven para Java</strong>
<ul>
<li>Estructuras de Proyectos</li>
<li>Metas personalizadas</li>
</ul>
</li>
<li><strong>Gestor de proyectos para Java</strong>
<ul>
<li>Gestiona proyectos Java, biblioteca referenciadas, archivos de recurso, paquetes, clases y miembros de clase.</li>
</ul>
</li>
<li><strong>Visual Studio IntelliCode</strong>
<ul>
<li>Desarrollo asistido por IA</li>
</ul>
</li>
</ul>
<h2>Prerrequisitos</h2>
<p>Para el correcto funcionamiento de la extensión de Java, es necesario tener instalado los siguientes componentes:</p>
<ol>
<li><strong>Visual Studio Code</strong> actualizado.</li>
<li><strong>Java Development Kit JDK 17 (LTS)</strong> o superior.</li>
</ol>
<blockquote>
<p>Se recomienda que instalen la versión distribuida por <strong>AdoptOpenJDK</strong> o <strong>Zulu</strong></p>
</blockquote>
<hr>
<h2>Instalación de Java Extension Pack</h2>
<h3>Paso 1 — Abrir el Visual Studio Code</h3>
<h3>Paso 2 — Ir al menú Extensiones</h3>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/3.png?raw=true" alt="Menú de extensiones en VSCode"></p>
<h3>Paso 3 — Filtrar por Language Packs</h3>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/4.png?raw=true" alt="Java Extension Pack en la lista de extensiones">
Ir a <strong>Filtrar de extensiones &gt; Categoría &gt; Language Packs</strong>.</p>
<hr>
<h3>Paso 4 — Instalar Java Extension Pack</h3>
<p>En la lista de extensiones existentes, instalar la <strong>Java Extension Pack</strong>.
<img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/5.png?raw=true" alt="Explorador con opción de crear proyecto Java"></p>
<h3>Paso 5 — Verificar la instalación</h3>
<p>Una vez instalada, volvemos al <strong>Explorador</strong> (<code>Ctrl + Shift + E</code>) y veremos que al lado izquierdo aparece la opción de crear un proyecto Java.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/6.png?raw=true" alt="Selección del tipo de proyecto Java"></p>
<hr>
<p>Si la conexión es muy lenta y no descarga, se puede instalar manualmente siguiendo estos pasos:</p>
<h1>Instalar una extensión de VS Code desde un archivo .vsix</h1>
<h2>Opción A — Desde la interfaz de VS Code</h2>
<ol>
<li>Abrir la pestaña <strong>Extensiones</strong>: <code>Ctrl+Shift+X</code></li>
<li>Hacer clic en los <strong><code>...</code></strong> (menú de tres puntos, arriba a la derecha del panel)</li>
<li>Elegir <strong>Install from VSIX...</strong></li>
<li>Seleccionar el archivo <code>.vsix</code> que se descargó (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)</li>
</ol>
<h2>Opción B — Desde línea de comandos</h2>
<p>​<code>bash code --install-extension ruta/al/archivo.vsix ​</code></p>
<p>Reemplazá <code>ruta/al/archivo.vsix</code> por la ubicación real del archivo descargado (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)</p>
<h3>Paso 6 — Crear un nuevo proyecto Java</h3>
<p>Al presionar el botón <strong>"Create Java Project"</strong> aparecerá una ventana donde podremos escoger el tipo de proyecto a crear. Seleccionamos <strong>"No build tools"</strong> para crear un proyecto básico sin gestor de construcción y luego <code>Enter</code>.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/7.png?raw=true" alt="Opciones de tipo de proyecto"></p>
<blockquote>
<p><strong>Nota:</strong> Si no aparece el botón "Create Java Project" en el Explorador, podemos abrir la paleta de comandos (<code>Ctrl + Shift + P</code>), escribir <strong>"Java: Create Java Project"</strong> y seleccionarlo de la lista; ahí aparecerán las mismas opciones (Maven, Gradle, No build tools, etc.) y continuamos con el Paso 7 con normalidad. Si tampoco aparece ese comando, corremos <strong>"Java: Clean Java Language Server Workspace"</strong> y reiniciamos Visual Studio Code.</p>
</blockquote>
<hr>
<h3>Paso 7 — Seleccionar la ubicación del proyecto</h3>
<p>Aparecerá una ventana que nos pide la ruta dentro del disco donde crearemos el proyecto. Al llegar a la ubicación seleccionada, dar click en <strong>"Select the project location"</strong>.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/8.png?raw=true" alt="Selección de la ubicación del proyecto"></p>
<hr>
<h3>Paso 8 — Asignar nombre al proyecto</h3>
<p>Se pedirá el nombre del proyecto que queremos crear. Como ejemplo podemos dar el nombre <strong>"Ciclo2-clase01"</strong> y damos <code>Enter</code>.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/9.png?raw=true" alt="Nombre del proyecto Java"></p>
<hr>
<h3>Paso 9 — Explorar la estructura del proyecto</h3>
<p>Visual Studio Code creará el proyecto y lo abrirá en el Explorador. Este proyecto de ejemplo solo incluye un archivo llamado <code>App.java</code> en la carpeta <code>src</code> que imprime en pantalla <code>"Hello, World!"</code>.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/10.png?raw=true" alt="Estructura del proyecto en el Explorador"></p>
<hr>
<h3>Paso 10 — Ejecutar el programa Java</h3>
<p>Para ejecutar el programa Java, podremos darle en el botón de la parte superior derecha de la ventana y la opción <strong>Run Java</strong>, o en el enlace <strong>Run</strong> que se encuentra en la parte superior del método <code>main()</code>.
<img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/11.png?raw=true" alt="Ejecución del proyecto Java en la terminal"></p>
<h3>Paso 11 — Ver el resultado en la terminal</h3>
<p>Visual Studio Code iniciará el proceso de compilación y ejecución de la clase. Cuando termine ese proceso, en la terminal aparecerá el mensaje <strong>"Hello, World!"</strong>.</p>
<p><img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/12.png?raw=true" alt="Ejecución del proyecto Java en la terminal"></p>
<hr>
<h3>Paso 12 — ¡Listo!</h3>
<p>Ya tenemos Visual Studio Code configurado con la extensión para el trabajo con Java.</p>
<blockquote>
<p><strong>Ahora sí estamos listos para codificar en Lenguaje Java.</strong></p>
</blockquote>
<hr>
<h2>EXTRAS. Atajos de Teclado y Productividad</h2>
<p>Para mantener un flujo de trabajo ágil, utilizá los siguientes atajos:</p>

Acción | Atajo en VS Code
-- | --
Formatear código | Shift + Alt + F
Sugerencias de código | Ctrl + Espacio
Imprimir en consola | Escribir sysout + Tab
Ejecutar programa | F5 o F6


<blockquote>
<p><strong>Nota:</strong> Recordá eliminar los comentarios automáticos innecesarios y mantener la sangría (indentación) correcta para facilitar la lectura del código.</p>
</blockquote>
<h2>Configuración Visual y Output</h2>
<p>Se puede personalizar la apariencia del editor para mejorar la visibilidad:</p>
<ol>
<li><strong>Fuentes y Colores:</strong> Acceder a la configuración con <code>Ctrl + ,</code> (coma) para modificar el tamaño de fuente o el tema de color.</li>
<li><strong>Terminal de Salida:</strong> Los resultados de la ejecución se visualizarán en la <strong>Terminal Integrada</strong> ubicada en la parte inferior. Se puede abrir o cerrar la terminal rápidamente utilizando la combinación de teclas <code>Ctrl + ñ</code>.</li>
</ol>
<hr>
<p>← <a href="https://claude.ai/chat/Introducci%C3%B3n-a-vsCode">Introducción a VS Code</a> . <a href="https://claude.ai/chat/Home">🏠 Inicio</a> · <a href="https://claude.ai/chat/Preparaci%C3%B3n-del-entorno-Java-Web">Preparación del entorno Java Web →</a></p>
<hr></body></html><!--EndFragment-->
</body>
</html>Esta guía está diseñada para facilitar la transición hacia **Visual Studio Code (VS Code)**, optimizando el entorno de desarrollo para los cursos de programación avanzada.

---

## 1. Instalación y Preparación del Entorno
A diferencia de IDEs como NetBeans o Eclipse, VS Code funciona mediante extensiones. Es necesario asegurarse de tener los siguientes componentes:

1. **Descargar VS Code:** El instalador oficial se puede obtener desde [[code.visualstudio.com](https://code.visualstudio.com/)](https://code.visualstudio.com/).

## Instalación de Extensión Java en Visual Studio Code

---
<div align="center">
  <img src="https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/1.png?raw=true" alt="Opciones de instalación de VSCode for Java" width="50%">
</div>

Para trabajar con el lenguaje de programación Java en Visual Studio Code, tenemos dos opciones de instalación:

1. **Descarga de la versión de Visual Studio Code for Java**, la cual contiene los elementos necesarios y recomendados para trabajar con este lenguaje. Dicho instalador está disponible para Windows y para MacOS.

![Página de descarga de VSCode for Java](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/2.png?raw=true)

2. **Si ya tiene instalado el Visual Studio Code anteriormente**, puede instalar el **Java Extension Pack** que contiene las extensiones recomendadas para el trabajo con Java.

---

En este documento se ilustra el proceso de instalación de la **opción número 2**.

## Java Extension Pack

Java Extension Pack está compuesta por varias extensiones que se han identificado como las necesarias para la gestión de proyectos Java:

- **Soporte del Lenguaje Java™ por Red Hat**
  - Navegación de código
  - Autocompletado
  - Refactoring
  - Atajos de código
- **Debugger para Java**
  - Debugging
- **Java Test Runner**
  - Ejecución y depuración de casos de prueba JUnit/TestNG
- **Maven para Java**
  - Estructuras de Proyectos
  - Metas personalizadas
- **Gestor de proyectos para Java**
  - Gestiona proyectos Java, biblioteca referenciadas, archivos de recurso, paquetes, clases y miembros de clase.
- **Visual Studio IntelliCode**
  - Desarrollo asistido por IA

## Prerrequisitos

Para el correcto funcionamiento de la extensión de Java, es necesario tener instalado los siguientes componentes:

1. **Visual Studio Code** actualizado.
2. **Java Development Kit JDK 17 (LTS)** o superior.

> Se recomienda que instalen la versión distribuida por **AdoptOpenJDK** o **Zulu**

---

## Instalación de Java Extension Pack

### Paso 1 — Abrir el Visual Studio Code

### Paso 2 — Ir al menú Extensiones
![Menú de extensiones en VSCode](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/3.png?raw=true)

### Paso 3 — Filtrar por Language Packs
![Java Extension Pack en la lista de extensiones](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/4.png?raw=true)
Ir a **Filtrar de extensiones > Categoría > Language Packs**.

---

### Paso 4 — Instalar Java Extension Pack

En la lista de extensiones existentes, instalar la **Java Extension Pack**.
![Explorador con opción de crear proyecto Java](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/5.png?raw=true)


### Paso 5 — Verificar la instalación

Una vez instalada, volvemos al **Explorador** (`Ctrl + Shift + E`) y veremos que al lado izquierdo aparece la opción de crear un proyecto Java.

![Selección del tipo de proyecto Java](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/6.png?raw=true)

---
Si la conexión es muy lenta y no descarga, se puede instalar manualmente siguiendo estos pasos:

# Instalar una extensión de VS Code desde un archivo .vsix

## Opción A — Desde la interfaz de VS Code

1. Abrir la pestaña **Extensiones**: `Ctrl+Shift+X`
2. Hacer clic en los **`...`** (menú de tres puntos, arriba a la derecha del panel)
3. Elegir **Install from VSIX...**
4. Seleccionar el archivo `.vsix` que se descargó (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)

## Opción B — Desde línea de comandos

​```bash
code --install-extension ruta/al/archivo.vsix
​```

Reemplazá `ruta/al/archivo.vsix` por la ubicación real del archivo descargado (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)


### Paso 6 — Crear un nuevo proyecto Java

Al presionar el botón **"Create Java Project"** aparecerá una ventana donde podremos escoger el tipo de proyecto a crear. Seleccionamos **"No build tools"** para crear un proyecto básico sin gestor de construcción y luego `Enter`.

![Opciones de tipo de proyecto](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/7.png?raw=true)

> **Nota:** Si no aparece el botón "Create Java Project" en el Explorador, podemos abrir la paleta de comandos (`Ctrl + Shift + P`), escribir **"Java: Create Java Project"** y seleccionarlo de la lista; ahí aparecerán las mismas opciones (Maven, Gradle, No build tools, etc.) y continuamos con el Paso 7 con normalidad. Si tampoco aparece ese comando, corremos **"Java: Clean Java Language Server Workspace"** y reiniciamos Visual Studio Code.

---

### Paso 7 — Seleccionar la ubicación del proyecto

Aparecerá una ventana que nos pide la ruta dentro del disco donde crearemos el proyecto. Al llegar a la ubicación seleccionada, dar click en **"Select the project location"**.

![Selección de la ubicación del proyecto](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/8.png?raw=true)

---

### Paso 8 — Asignar nombre al proyecto

Se pedirá el nombre del proyecto que queremos crear. Como ejemplo podemos dar el nombre **"Ciclo2-clase01"** y damos `Enter`.

![Nombre del proyecto Java](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/9.png?raw=true)

---

### Paso 9 — Explorar la estructura del proyecto

Visual Studio Code creará el proyecto y lo abrirá en el Explorador. Este proyecto de ejemplo solo incluye un archivo llamado `App.java` en la carpeta `src` que imprime en pantalla `"Hello, World!"`.

![Estructura del proyecto en el Explorador](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/10.png?raw=true)

---

### Paso 10 — Ejecutar el programa Java

Para ejecutar el programa Java, podremos darle en el botón de la parte superior derecha de la ventana y la opción **Run Java**, o en el enlace **Run** que se encuentra en la parte superior del método `main()`.
![Ejecución del proyecto Java en la terminal](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/11.png?raw=true)

### Paso 11 — Ver el resultado en la terminal

Visual Studio Code iniciará el proceso de compilación y ejecución de la clase. Cuando termine ese proceso, en la terminal aparecerá el mensaje **"Hello, World!"**.

![Ejecución del proyecto Java en la terminal](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/12.png?raw=true)

---

### Paso 12 — ¡Listo!

Ya tenemos Visual Studio Code configurado con la extensión para el trabajo con Java.

> **Ahora sí estamos listos para codificar en Lenguaje Java.**

---

## EXTRAS. Atajos de Teclado y Productividad

Para mantener un flujo de trabajo ágil, utilizá los siguientes atajos:

| Acción | Atajo en VS Code | 
| :--- | :--- | 
| **Formatear código** | `Shift + Alt + F` |
| **Sugerencias de código** | `Ctrl + Espacio` | 
| **Imprimir en consola** | Escribir `sysout` + `Tab` | 
| **Ejecutar programa** | `F5` o `F6` | 

> **Nota:** Recordá eliminar los comentarios automáticos innecesarios y mantener la sangría (indentación) correcta para facilitar la lectura del código.

## Configuración Visual y Output

Se puede personalizar la apariencia del editor para mejorar la visibilidad:

1. **Fuentes y Colores:** Acceder a la configuración con `Ctrl + ,` (coma) para modificar el tamaño de fuente o el tema de color.
2. **Terminal de Salida:** Los resultados de la ejecución se visualizarán en la **Terminal Integrada** ubicada en la parte inferior. Se puede abrir o cerrar la terminal rápidamente utilizando la combinación de teclas `Ctrl + ñ`.

---

← [[Introducción a VS Code](https://claude.ai/chat/Introducci%C3%B3n-a-vsCode)](Introducción-a-vsCode) . [[🏠 Inicio](https://claude.ai/chat/Home)](Home) · [[Preparación del entorno Java Web →](https://claude.ai/chat/Preparaci%C3%B3n-del-entorno-Java-Web)](Preparación-del-entorno-Java-Web)

---