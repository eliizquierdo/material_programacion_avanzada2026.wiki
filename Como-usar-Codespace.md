# ☁️ Cómo usar GitHub Codespace

GitHub Codespace es un entorno de desarrollo que corre **directamente en el navegador**, con Java, Maven, Tomcat y la base de datos ya configurados. No necesitás instalar nada en tu computadora.

---

## 1. Abrir el Codespace desde la wiki

En cada página de la wiki que tiene código Java vas a ver este banner al principio:

> 📦 **Proyecto:** `mini-crud-sql` (Tema 3 — JDBC + MySQL) — [⬇️ Descargar ZIP](#) · [☁️ Abrir en Codespace](#)

Hacé clic en **☁️ Abrir en Codespace**.

Se abre una pantalla de GitHub. Hacé clic en **Create new codespace**:

<p align="center">
  <img src="https://github.com/eliizquierdo/material-programacion-avanzada/raw/main/S3-codespace/crear-codespace.png?raw=true" alt="Crear Codespace" width="500">
</p>

> ⏳ La primera vez tarda **2 a 3 minutos** mientras instala Maven, MariaDB y Tomcat automáticamente.

---

## 2. Abrir la terminal

Cuando cargue VS Code en el navegador, abrí la terminal con:

**`` Ctrl + ` ``** (la tecla del acento grave, abajo a la izquierda)

O desde el menú: **Terminal → New Terminal**

---

## 3. Iniciar Tomcat y desplegar el proyecto

En la terminal escribí estos dos comandos, **en ese orden**:

```bash
tomcat-start
```

Esperá que diga `✅ Tomcat iniciado en puerto 8080`, y después:

```bash
deploy
```

Esperá que diga `✅ Desplegado.`

---

## 4. Abrir la app en el navegador

Codespaces va a mostrar una notificación azul abajo a la derecha para abrir el puerto 8080. Hacé clic en **Open in Browser**.

Si no aparece la notificación, andá a la pestaña **Ports** en el panel inferior y hacé clic en el 🌐 del puerto 8080.

La URL que se abre muestra la página de inicio de Tomcat. Agregale el nombre del proyecto al final:

| Proyecto | URL a agregar |
|---|---|
| mini-crud0 | `/mini-crud0` |
| mini-crud1 | `/mini-crud1` |
| mini-crud-sql | `/mini-crud-sql` |
| mini-crud-alumno-sql | `/mini-crud-alumno-sql` |

Por ejemplo:
```
https://xxxx-8080.app.github.dev/mini-crud-sql
```

---

## 5. Explorar y editar el código

El código del proyecto está en `src/main/java/`. Podés abrirlo desde el explorador de archivos de VS Code (panel izquierdo).

Cada vez que modifiques algo, volvé a correr `deploy` en la terminal para ver los cambios:

```bash
deploy
```

---

## 6. Volver a usar un Codespace que ya creaste

Los Codespaces se guardan automáticamente. Si cerraste el navegador y querés volver:

1. Andá a [github.com/codespaces](https://github.com/codespaces)
2. Hacé clic en el Codespace que creaste antes

Al abrirse, solo necesitás correr:

```bash
tomcat-start
```

> MariaDB arranca sola. No hace falta correr `deploy` de nuevo si no cambiaste el código.

---

## 7. Comandos disponibles

| Comando | ¿Qué hace? |
|---|---|
| `tomcat-start` | Inicia el servidor Tomcat en el puerto 8080 |
| `tomcat-stop` | Detiene Tomcat |
| `tomcat-log` | Muestra los logs en tiempo real (útil para ver errores) |
| `deploy` | Compila el proyecto y lo despliega en Tomcat |
| `mysql-escuela` | Abre la consola de MariaDB en la base de datos `escuela` |

---

## 8. Ver errores

Si la app no funciona, mirá los logs de Tomcat:

```bash
tomcat-log
```

Presioná `Ctrl + C` para salir del log.

---

← [Preparación del entorno Java Web](S3.1.1‐Preparación-del-entorno) · [🏠 Inicio](Home) · [Introducción a la Web →](Introducción-a-la-Web)
