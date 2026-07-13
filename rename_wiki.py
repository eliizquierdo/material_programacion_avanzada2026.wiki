import subprocess
import urllib.parse
import glob

mapping = {
    "S3.1.1‐Preparación-del-entorno": "Preparación-del-entorno-Java-Web",
    "S3.1.2‐Introducción-a-Maven": "Introducción-a-Maven",
    "S3.1.2b-Ciclo-de-una-peticion-web": "Ciclo-de-una-peticion-web",
    "S3.1.3‐Archivos-jsp": "Archivos-JSP",
    "S3.1.4‐Servlet": "Servlet",
    "S3.1.5-Primer-formulario-con-Servlet": "Primer-formulario-con-Servlet",
    "S3.1.6-HTTP-Sessions": "HTTP-Sessions",
    "S3.2.0-Patron-PRG": "Patron-PRG",
    "S3.2.1‐Qué-es-el-MVC": "Que-es-el-MVC",
    "S3.2.2‐0Ejemplo-de-proyecto-básico-con-MVC": "Ejemplo-de-proyecto-basico-con-MVC",
    "s3.2.2‐1vista‐index": "Vista-index",
    "s3.2.2‐2vista‐agregar-persona": "Vista-Agregar-Persona",
    "s3.2.2‐3vista‐listar-personas": "Vista-Listar-Personas-Fase1",
    "s3.2.2‐4PersonaControladorServlet": "Controlador-PersonaControladorServlet",
    "s3.2.2‐5PersonaDAO‐VO": "Modelo-PersonaDAO-VO",
    "s3.2.2‐6PersonaControladorServlet2": "Controlador-PersonaControladorServlet2",
    "s3.2.2‐7vista‐editar‐persona": "Vista-Editar-Persona",
    "s3.2.2‐8vista‐listar‐personas": "Vista-Listar-Personas-Fase2",
    "s3.2.2‐9jstl": "Uso-de-JSTL",
    "s3.2.2-persona-form-simple-vs-robusta": "Comparativa-persona-form",
    "S3.3.1-Introduccion": "Introduccion-Conexion-BD",
    "S3.3.2-Clase-Conexion": "Clase-Conexion",
    "S3.3.3-Clase-PersonaDAO-actualizada": "Clase-PersonaDAO-actualizada",
    "S3.3.4-Resumen": "Resumen-Conexion-BD",
    "S3.4.1-Introduccion": "Introduccion-BD-Herencia",
    "S3.4.2-Clase-AlumnoVO-y-AlumnoDAO": "Clase-AlumnoVO-y-AlumnoDAO",
    "S3.4.4-Clase-AlumnoControladorServlet": "Clase-AlumnoControladorServlet",
    "S3.4.5-VISTA": "Modificaciones-VISTA-Alumnos",
    "S3.4.6-Resumen": "Resumen-BD-Herencia",
    "S3.5‐Anexo1‐ubuntu": "Anexo-Instalacion-Ubuntu",
    "S3.5-Anexo2-resumen-completo-servlets": "Anexo-Resumen-completo-Servlets",
    "S3.5‐Anexo3": "Anexo-Patron-PRG",
    "S3.5‐Anexo4": "Anexo-Transacciones",
    "S3.5‐Anexo5": "Anexo-Errores-frecuentes",
}

print("== Paso 1: renombrar archivos ==")
for old, new in mapping.items():
    old_file = f"{old}.md"
    new_file = f"{new}.md"
    result = subprocess.run(["git", "mv", old_file, new_file], capture_output=True, text=True)
    if result.returncode != 0:
        print(f"AVISO: no se pudo mover '{old_file}' -> '{new_file}': {result.stderr.strip()}")
    else:
        print(f"OK: {old_file} -> {new_file}")

print("\n== Paso 2: actualizar enlaces en todos los .md ==")
md_files = glob.glob("*.md")
for old, new in mapping.items():
    old_enc = urllib.parse.quote(old)
    new_enc = urllib.parse.quote(new)
    for fname in md_files:
        with open(fname, "r", encoding="utf-8") as f:
            content = f.read()
        new_content = content.replace(old, new).replace(old_enc, new_enc)
        if new_content != content:
            with open(fname, "w", encoding="utf-8") as f:
                f.write(new_content)
            print(f"Actualizado enlace en {fname}: {old} -> {new}")

print("\nListo. Revisa 'git status' y 'git diff' antes de commitear.")
