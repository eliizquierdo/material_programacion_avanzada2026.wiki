Esta guía está diseñada para facilitar la transición hacia **Visual Studio Code (VS Code)**, optimizando el entorno de desarrollo para los cursos de programación avanzada.
 
---
 
## 1. Instalación y Preparación del Entorno
A diferencia de IDEs como NetBeans o Eclipse, VS Code funciona mediante extensiones. Es necesario asegurarse de tener los siguientes componentes:
 
1. **Descargar VS Code:** El instalador oficial se puede obtener desde [code.visualstudio.com](https://code.visualstudio.com/).
## Instalación de Extensión Java en Visual Studio Code
 
---
 
![Opciones de instalación de VSCode for Java](https://github.com/eliizquierdo/material_programacion_avanzada2026/raw/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/1.png)
 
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

> 💡 **¿Poco espacio en disco?** En realidad no es imprescindible instalar el pack completo — lo único que se usa de verdad en este curso es **Language Support for Java** (de Red Hat) y **Debugger for Java**. Si te falta espacio o la conexión es lenta, podés buscar e instalar solo esas dos extensiones sueltas en vez del Java Extension Pack, con el mismo resultado.

> 💡 **Si la conexión es muy lenta y no descarga, se puede instalar manualmente siguiendo estos pasos:**
 Instalar una extensión de VS Code desde un archivo .vsix
 Opción A — Desde la interfaz de VS Code
 1. Abrir la pestaña Extensiones: `Ctrl+Shift+X`
 2. Hacer clic en los `...` (menú de tres puntos, arriba a la derecha del panel)
 3. Elegir Install from VSIX...
 4. Seleccionar el archivo `.vsix` que se descargó (de aquí: Language Support for Java `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/redhat/vsextensions/java/1.55.2026060409/vspackage?targetPlatform=win32-x64` y   
 Debugger for Java `https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-debug/latest/vspackage`)
 
Opción B — Desde línea de comandos
 
   ```
   code --install-extension ruta/al/archivo.vsix
   ```
 
   Reemplaza `ruta/al/archivo.vsix` por la ubicación real del archivo descargado (los mismos dos links de arriba: Language Support for Java y Debugger for Java).
 
> Nota: si tu máquina es Ubuntu/Linux en vez de Windows, el link de Language Support for Java cambia el final a `?targetPlatform=linux-x64` en vez de `win32-x64`.
 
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
 
Para ejecutar el programa Java, se puede hacer clic en el botón de la parte superior derecha de la ventana y elegir la opción **Run Java**, o en el enlace **Run** que se encuentra en la parte superior del método `main()`.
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
 
Para mantener un flujo de trabajo ágil, utiliza los siguientes atajos:
 
| Acción | Atajo en VS Code | 
| :--- | :--- | 
| **Formatear código** | `Shift + Alt + F` |
| **Sugerencias de código** | `Ctrl + Espacio` | 
| **Imprimir en consola** | Escribir `sysout` + `Tab` | 
| **Ejecutar programa** | `F5` o `F6` | 
 
> **Nota:** Recuerda eliminar los comentarios automáticos innecesarios y mantener la sangría (indentación) correcta para facilitar la lectura del código.
 
## Configuración Visual y Output
 
Se puede personalizar la apariencia del editor para mejorar la visibilidad:
 
1. **Fuentes y Colores:** Acceder a la configuración con `Ctrl + ,` (coma) para modificar el tamaño de fuente o el tema de color.
2. **Terminal de Salida:** Los resultados de la ejecución se visualizarán en la **Terminal Integrada** ubicada en la parte inferior. Se puede abrir o cerrar la terminal rápidamente utilizando la combinación de teclas `Ctrl + ñ`.
---
 
← [Introducción a VS Code](Introducción-a-VSCode) · [🏠 Inicio](Home) · [Preparación del entorno Java Web →](Preparación-del-entorno-Java-Web)
 
---
 