
Esta guía está diseñada para facilitar la transición hacia **Visual Studio Code (VS Code)**, optimizando el entorno de desarrollo para los cursos de programación avanzada.

---

## 1. Instalación y Preparación del Entorno
A diferencia de IDEs como NetBeans o Eclipse, VS Code funciona mediante extensiones. Debés asegurarte de tener los siguientes componentes:

1. **Descargar VS Code:** Podés obtener el instalador oficial desde [code.visualstudio.com](https://code.visualstudio.com/).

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
2. **Java Development Kit JDK 11 (LTS)** o superior.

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

1. Abrí la pestaña **Extensiones**: `Ctrl+Shift+X`
2. Hacé clic en los **`...`** (menú de tres puntos, arriba a la derecha del panel)
3. Elegí **Install from VSIX...**
4. Seleccioná el archivo `.vsix` que descargaste (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)

## Opción B — Desde línea de comandos

​```bash
code --install-extension ruta/al/archivo.vsix
​```

Reemplazá `ruta/al/archivo.vsix` por la ubicación real del archivo descargado (de aquí: https://marketplace.visualstudio.com/_apis/public/gallery/publishers/vscjava/vsextensions/vscode-java-pack/latest/vspackage)


### Paso 6 — Crear un nuevo proyecto Java

Al presionar el botón **"Create Java Project"** aparecerá una ventana donde podremos escoger el tipo de proyecto a crear. Seleccionamos **"No build tools"** para crear un proyecto básico sin gestor de construcción y luego `Enter`.

![Opciones de tipo de proyecto](https://github.com/eliizquierdo/material_programacion_avanzada2026/blob/main/imagenes-wiki/parte1-introduccion/primeros-pasos-vscode/7.png?raw=true)

> **¿No aparece el botón "Create Java Project"?**
>
> Si al ir al Explorador (`Ctrl + Shift + E`) no ves la opción de crear un proyecto Java, hacé lo siguiente:
>
> 1. Abrí la paleta de comandos con `Ctrl + Shift + P`.
> 2. Escribí **"Java: Create Java Project"** y seleccionalo de la lista.
> 3. Vas a ver las mismas opciones que en la imagen de arriba (Maven, Gradle, No build tools, etc.). Seleccioná **"No build tools"** y continuá con el Paso 7 con normalidad.
>
> Si tampoco aparece ese comando en la paleta, es señal de que el Java Extension Pack no terminó de instalarse o de activarse. Probá:
> - Reiniciar VS Code por completo.
> - Correr **"Java: Clean Java Language Server Workspace"** desde la paleta de comandos (`Ctrl + Shift + P`) y reiniciar de nuevo.
> - Verificar en la pestaña de Extensiones que el **Extension Pack for Java** figure como instalado (no solo "descargando").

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

Podés personalizar la apariencia del editor para mejorar la visibilidad:

1. **Fuentes y Colores:** Accedé a la configuración con `Ctrl + ,` (coma) para modificar el tamaño de fuente o el tema de color.
2. **Terminal de Salida:** Los resultados de la ejecución se visualizarán en la **Terminal Integrada** ubicada en la parte inferior. Podés abrir o cerrar la terminal rápidamente utilizando la combinación de teclas `Ctrl + ñ`.

---

← [Introducción a VS Code](Introducción-a-vsCode) . [🏠 Inicio](Home) · [Preparación del entorno Java Web →](Preparación-del-entorno-Java-Web)

---

 
