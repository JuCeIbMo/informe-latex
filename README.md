# Plantilla de informes en LaTeX

Plantilla para informes universitarios en español, organizada por capítulos.
El contenido que trae es **de ejemplo**: muestra cómo se ven párrafos, listas,
citas, ecuaciones, tablas y figuras en esta plantilla, y está pensado para
reemplazarse.

## Empezar un informe nuevo

```bash
cp -r informe-template mi-informe
cd mi-informe
rm -rf .git && git init        # historial limpio para el informe nuevo
./compilar.sh                  # verificar que compila antes de tocar nada
```

## Checklist

- [ ] **`config/metadata.tex`** — universidad, facultad, encabezado, título,
      materia, docente, fecha. Es el **único** archivo con datos del informe:
      el encabezado de página y los metadatos del PDF salen de acá.
- [ ] **Estudiantes** — en el mismo archivo, una línea `\estudiante{Apellido
      Nombre}` por persona, en orden alfabético. Funciona con cualquier
      cantidad; la carátula ajusta las filas y la etiqueta
      (`Estudiante:` / `Estudiantes:`) sola.
- [ ] **`figures/logo.png`** — reemplazar por el logo de la institución
      (también sirve `.pdf`, `.jpg` o `.jpeg`). Si no hay logo, borrarlo: la
      carátula deja el espacio y sigue funcionando.
- [ ] **`chapters/`** — reemplazar el contenido de ejemplo. Los capítulos
      actuales (introducción, objetivos, alcance, metas, desarrollo,
      conclusiones) son la estructura típica; agregar, renombrar o quitar
      según pida la materia.
- [ ] **`main.tex`** — ajustar la lista de `\input` si se agregaron o
      quitaron capítulos. Es lo único que se toca de este archivo.
- [ ] **`tables/`** — borrar `ejemplo-tabla.tex` y crear un archivo por tabla.
- [ ] **`figures/`** — borrar `ejemplo-figura.png` y agregar las imágenes
      reales.
- [ ] **`referencias.bib`** — cargar las fuentes reales. Solo aparecen en la
      bibliografía las que se citan con `\cite{}`.
- [ ] **Compilar y revisar** `main.pdf`.

## Compilar

```bash
./compilar.sh          # main.tex
./compilar.sh otro     # otro.tex
```

Receta: `pdflatex → biber → pdflatex ×2`. Los auxiliares quedan en `build/`
(descartable, se puede borrar en cualquier momento) y el PDF final se copia a
la raíz como `main.pdf`.

En VS Code / VSCodium, LaTeX Workshop ya trae la misma receta configurada en
`.vscode/settings.json`; compila con `Ctrl+Alt+B`.

Requiere una instalación de TeX Live con `pdflatex`, `biber`, `biblatex`,
`babel-spanish`, `psnfss` (Times) y `tex-gyre` (Heros).

## Cómo está organizado

| Ruta | Qué es |
|---|---|
| `main.tex` | Secuencia de lectura del documento. Sin contenido propio. |
| `config/metadata.tex` | Datos del informe. **El único archivo obligatorio de editar.** |
| `preambulo.tex` | Paquetes, tipografía, encabezado, bibliografía. |
| `config/estilos.tex` | Fuente de la carátula y lista de estudiantes variable. |
| `config/tablas.tex` | Estilo estándar de tablas (`tablaEstandar`). |
| `caratula.tex` | Portada. Sin texto propio: todo sale de `metadata`. |
| `chapters/NN-nombre/` | Un capítulo por carpeta; el prefijo fija el orden. |
| `figures/`, `tables/` | Recursos; se referencian sin ruta / con `\input`. |
| `referencias.bib` | Bibliografía (biblatex + biber, estilo APA). |

Detalle completo de convenciones: [AGENTS.md](AGENTS.md).

## Tipografía

- **Cuerpo y matemáticas:** Times (`mathptmx`), para que texto y fórmulas
  compartan la misma familia.
- **Carátula:** sans (TeX Gyre Heros ≈ Helvetica), para contrastar. Se cambia
  en un solo lugar: la macro `\fuenteCaratula` en `config/estilos.tex`.
