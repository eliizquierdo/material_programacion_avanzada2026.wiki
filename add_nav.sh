#!/usr/bin/env bash
# Adds prev / home / next navigation to every wiki page
set -euo pipefail
cd "$(dirname "$0")"

# ── Ordered sequence: "filename_without_ext|Short display name" ──────────────
PAGES=(
  "Arrancando-con-vsCode|Preparando el entorno"
  "Introducción-a-la-Web|Introducción a la Web"
  "Mini-Tutorial-HTML|Mini Tutorial de HTML"
  "S3.1.1‐Preparación-del-entorno|Preparación del entorno"
  "S3.1.2‐Introducción-a-Maven|Introducción a Maven"
  "S3.1.2b-Ciclo-de-una-peticion-web|Ciclo de una petición web"
  "S3.1.3‐Archivos-jsp|Archivos JSP"
  "S3.1.4‐Servlet|¿Qué es un Servlet?"
  "S3.1.5-Primer-formulario-con-Servlet|Mi primer formulario"
  "S3.1.6-HTTP-Sessions|HTTP Sessions"
  "S3.2.0-Patron-PRG|Patrón PRG"
  "S3.2.1‐Qué-es-el-MVC|¿Qué es el MVC?"
  "S3.2.2‐0Ejemplo-de-proyecto-básico-con-MVC|MINI-CRUD: Ejemplo completo"
  "s3.2.2‐1vista‐index|VISTA: index"
  "s3.2.2‐2vista‐agregar-persona|VISTA: Agregar Persona"
  "s3.2.2‐3vista‐listar-personas|VISTA: Listar Personas"
  "s3.2.2‐4PersonaControladorServlet|PersonaControladorServlet"
  "s3.2.2‐5PersonaDAO‐VO|PersonaDAO y PersonaVO"
  "s3.2.2‐6PersonaControladorServlet2|PersonaControladorServlet2"
  "s3.2.2‐7vista‐editar‐persona|VISTA: Editar Persona"
  "s3.2.2‐8vista‐listar‐personas|VISTA: Listar Personas (Fase 2)"
  "s3.2.2‐9jstl|JSTL: unicidad de código"
  "s3.2.2-persona-form-simple-vs-robusta|Comparativa persona-form.jsp"
  "S3.3.1-Introduccion|Introducción: BD + Web"
  "S3.3.2-Clase-Conexion|Clase Conexion"
  "S3.3.3-Clase-PersonaDAO-actualizada|Clase PersonaDAO actualizada"
  "S3.3.4-Resumen|Resumen Tema 3"
  "S3.4.1-Introduccion|Introducción: Herencia"
  "S3.4.2-Clase-AlumnoVO-y-AlumnoDAO|AlumnoVO y AlumnoDAO"
  "S3.4.4-Clase-AlumnoControladorServlet|AlumnoControladorServlet"
  "S3.4.5-VISTA|Modificaciones a la VISTA"
  "S3.4.6-Resumen|Resumen Tema 4"
  "S3.5‐Anexo1‐ubuntu|Instalación en Ubuntu"
  "S3.5-Anexo2-resumen-completo-servlets|Resumen completo de Servlets"
  "S3.5‐Anexo3|Patrón PRG (Anexo)"
  "S3.5‐Anexo4|Transacciones"
  "S3.5‐Anexo5|Errores frecuentes"
)

# ── Orphan pages (not in main sequence): add only Home link ──────────────────
ORPHANS=(
  "Instalación-desde-la-carpeta-Recursos"
  "S3.4.3-Clase-AlumnoDAO"
  "S3.5‐Anexo1‐Instalación-en-otro-sistema-operativo"
  "s3.2.2‐9PersonaControladorServlet3"
)

# ── Auto-pages: map each to its parent page ──────────────────────────────────
# Format: "auto-filename|parent-filename|parent display name"
AUTOS=(
  "auto-intro-web|Introducción-a-la-Web|Introducción a la Web"
  "auto-maven|S3.1.2‐Introducción-a-Maven|Introducción a Maven"
  "auto-ciclo|S3.1.2b-Ciclo-de-una-peticion-web|Ciclo de una petición web"
  "auto-jsp|S3.1.3‐Archivos-jsp|Archivos JSP"
  "auto-servlet|S3.1.4‐Servlet|¿Qué es un Servlet?"
  "auto-S3.1.6|S3.1.6-HTTP-Sessions|HTTP Sessions"
  "auto-prg|S3.2.0-Patron-PRG|Patrón PRG"
  "auto-mvc|S3.2.1‐Qué-es-el-MVC|¿Qué es el MVC?"
  "auto-tema2|S3.2.2‐0Ejemplo-de-proyecto-básico-con-MVC|MINI-CRUD"
  "auto-conexion|S3.3.2-Clase-Conexion|Clase Conexion"
  "auto-dao|S3.3.3-Clase-PersonaDAO-actualizada|Clase PersonaDAO"
  "auto-tema3|S3.3.4-Resumen|Resumen Tema 3"
  "auto-tema4|S3.4.6-Resumen|Resumen Tema 4"
)

append_nav() {
  local file="$1"
  local nav="$2"
  if grep -q "🏠 Inicio" "$file" 2>/dev/null; then
    echo "  SKIP (nav exists): $file"
    return
  fi
  printf '\n\n---\n\n%s\n' "$nav" >> "$file"
  echo "  OK: $file"
}

# ── Main sequence pages ───────────────────────────────────────────────────────
total=${#PAGES[@]}
for i in "${!PAGES[@]}"; do
  IFS='|' read -r fn dn <<< "${PAGES[$i]}"
  file="${fn}.md"
  [[ -f "$file" ]] || { echo "  NOT FOUND: $file"; continue; }

  nav=""
  if [[ $i -gt 0 ]]; then
    IFS='|' read -r pf pd <<< "${PAGES[$((i-1))]}"
    nav+="← [${pd}](${pf}) · "
  fi
  nav+="[🏠 Inicio](Home)"
  if [[ $i -lt $((total-1)) ]]; then
    IFS='|' read -r nf nd <<< "${PAGES[$((i+1))]}"
    nav+=" · [${nd} →](${nf})"
  fi

  append_nav "$file" "$nav"
done

# ── Orphan pages ──────────────────────────────────────────────────────────────
for fn in "${ORPHANS[@]}"; do
  file="${fn}.md"
  [[ -f "$file" ]] || { echo "  NOT FOUND: $file"; continue; }
  append_nav "$file" "[🏠 Inicio](Home)"
done

# ── Auto-evaluation pages ─────────────────────────────────────────────────────
for entry in "${AUTOS[@]}"; do
  IFS='|' read -r afn pf pd <<< "$entry"
  file="${afn}.md"
  [[ -f "$file" ]] || { echo "  NOT FOUND: $file"; continue; }
  nav="← [Volver a ${pd}](${pf}) · [🏠 Inicio](Home)"
  append_nav "$file" "$nav"
done

echo ""
echo "Listo."
