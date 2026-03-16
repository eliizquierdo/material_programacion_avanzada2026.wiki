# Guía de Transición: De Eclipse/NetBeans a VS Code para Java

Esta guía está diseñada para facilitar la transición hacia **Visual Studio Code (VS Code)**, optimizando el entorno de desarrollo para los cursos de programación avanzada.

---

## 1. Instalación y Preparación del Entorno
A diferencia de IDEs como NetBeans o Eclipse, VS Code funciona mediante extensiones. Debés asegurarte de tener los siguientes componentes:

1. **Java Development Kit (JDK):** Es imprescindible contar con el JDK instalado en el sistema (versión 17 o superior).
2. [cite_start]**Extension Pack for Java:** Buscá en el Marketplace de VS Code e instalá el paquete de extensiones de Microsoft, que incluye soporte para lenguaje, depuración y herramientas de construcción[cite: 119].

## 2. Creación de un Nuevo Proyecto
En VS Code, la gestión de proyectos se centraliza en la **Paleta de Comandos**:

1. Presioná `Ctrl + Shift + P` para abrir la paleta de comandos.
2. Escribí y seleccioná `Java: Create Java Project`.
3. [cite_start]Seleccioná la opción **No Build Tools** para ejercicios iniciales o **Maven** para proyectos complejos[cite: 6, 14].
4. [cite_start]Seleccioná la carpeta de destino y asigná un nombre descriptivo al proyecto, tal como se recomienda en las buenas prácticas de desarrollo[cite: 29, 35].

## 3. Estructura de Clases y Paquetes
Es fundamental mantener la organización del código para que el compilador funcione correctamente:

1. [cite_start]**Creación del paquete:** Dentro de la carpeta `src`, creá una carpeta llamada `paquete`[cite: 30, 62].
2. [cite_start]**Clase Principal:** Creá el archivo `Principal.java` dentro de dicha carpeta[cite: 58, 64].
3. [cite_start]**Código base:** El archivo debe comenzar con la declaración `package paquete;` y el nombre de la clase debe coincidir con el del archivo (`public class Principal`)[cite: 63, 76, 103].

## 4. Atajos de Teclado y Productividad
Para mantener un flujo de trabajo ágil, utilizá los siguientes atajos equivalentes a los de NetBeans:

| Acción | Atajo en VS Code | [cite_start]Equivalente NetBeans [cite: 110] |
| :--- | :--- | :--- |
| **Formatear código** | `Shift + Alt + F` | `Alt + Shift + F` |
| **Sugerencias de código** | `Ctrl + Espacio` | `Ctrl + Espacio` |
| **Imprimir en consola** | Escribir `sysout` + `Tab` | Escribir `sout` + `Tab` |
| **Ejecutar programa** | `F5` o `F6` | `F6` |

> [cite_start]**Nota pedagógica:** Al igual que en NetBeans, recordá eliminar los comentarios automáticos innecesarios y mantener la sangría (indentación) correcta para facilitar la lectura del código[cite: 53, 105, 106].

## 5. Configuración Visual y Output
Podés personalizar la apariencia del editor para mejorar la visibilidad:

1. [cite_start]**Fuentes y Colores:** Accedé a la configuración con `Ctrl + ,` (coma) para modificar el tamaño de fuente o el tema de color, similar al menú *Tools -> Options* de NetBeans[cite: 114, 115].
2. [cite_start]**Terminal de Salida:** Los resultados de la ejecución se visualizarán en la **Terminal Integrada** ubicada en la parte inferior, cumpliendo la misma función que la sección *Output*[cite: 95, 108].