# AGENTS.md

Plantilla LaTeX para informes en español. Estructura base para mantener
documentos LaTeX organizados por capítulos. Cada capítulo es una carpeta
dentro de `chapters/` con su propio organizador y sus propias secciones; el
contenido actual es de un informe real, pero la arquitectura se mantiene
igual al reusar la plantilla. El contenido que trae es de ejemplo y esta
pensado para reemplazarse; ver README.md para el checklist de arranque.

## Por qué esta organización

La separación entre preámbulo, capítulos, imágenes y referencias permite que
LaTeX Workshop muestre una estructura navegable y que cada parte del
documento tenga una responsabilidad clara.

Objetivos de la organización:

- Mantener `main.tex` como punto de entrada del documento, sin contenido propio.
- Dividir el contenido en capítulos, y cada capítulo en secciones pequeñas y
  fáciles de localizar.
- Preparar carpetas para recursos gráficos y bibliografía.

## Qué va dónde

- **`main.tex`** — el documento principal. Solo define la secuencia de lectura:
  `\input` de `config/metadata` y `preambulo` (en ese orden — el preámbulo usa
  `\materia`, `\titulo` y `\estudiantes`), luego `caratula`, luego el
  organizador de cada capítulo en `chapters/` en orden, y finalmente
  `\printbibliography`. No le agregues contenido directamente.
- **`preambulo.tex`** — configuración compartida (tipografía, idioma,
  geometría, biblatex con backend biber y estilo apa, encabezado, hyperref al
  final). Único lugar para cambios de estilo global. No lleva datos del
  informe: el encabezado de página usa `\materia` y los metadatos del PDF
  usan `\titulo` y `\estudiantes`.
- **Tipografía** — cuerpo y matemáticas en Times (`mathptmx`); la carátula va
  en sans (TeX Gyre Heros) vía la macro `\fuenteCaratula` de
  `config/estilos.tex`, que es el único lugar donde se cambia.
- **`config/metadata.tex`** — único lugar con los datos parametrizables del
  documento: universidad, facultad, encabezado, título, materia, docente,
  fecha y la lista de estudiantes. `main.tex` lo `\input`ea antes que todo lo
  demás. Al reusar la plantilla, edita solo este archivo — no toques
  `caratula.tex`, `preambulo.tex` ni `main.tex` para cambiar datos.
  Los estudiantes se declaran como una secuencia de `\estudiante{Apellido
  Nombre}` dentro de `\estudiantes`, con la cantidad que haga falta: la
  carátula genera una fila por estudiante y elige sola entre `Estudiante:` y
  `Estudiantes:` (lógica en `config/estilos.tex`).
- **`caratula.tex`** — portada aislada. No lleva `\documentclass` ni
  `\begin{document}`/`\end{document}`; se inserta con `\input` desde
  `main.tex`. No tiene texto propio: todos los datos vienen de
  `config/metadata.tex`.
- **`chapters/NN-nombre/`** — una carpeta por capítulo. El prefijo numérico
  (`01-`, `02-`, ...) fija el orden de lectura.
  - **`chapters/NN-nombre/NN-nombre.tex`** — el organizador del capítulo: abre
    con `\section{Título del capítulo}` y hace `\input` de cada archivo de
    sección de esa misma carpeta, en orden. Es el único archivo que `main.tex`
    referencia directamente.
  - Los demás `.tex` de la carpeta son las secciones del capítulo (una por
    archivo, con su propio `\subsection`, o `contenido.tex` si el capítulo no
    se subdivide). Para agregar una sección nueva: crear el archivo dentro de
    la carpeta del capítulo y añadir su `\input` en el organizador de ese
    capítulo.
  - Importante: como `\input` en pdfLaTeX resuelve rutas relativas a la
    compilación (la raíz del proyecto) y no al archivo que lo invoca, todo
    `\input` dentro de un organizador de capítulo debe usar la ruta completa
    desde la raíz, por ejemplo `\input{chapters/02-objetivos/objetivo-general}`.
  - Para agregar un capítulo nuevo: crear `chapters/NN-nombre/` con su
    organizador `NN-nombre.tex` y añadir `\input{chapters/NN-nombre/NN-nombre}`
    en `main.tex`.
- **`config/estilos.tex`** — color y grosores de la regla del encabezado
  (`\cafeOscuro` y `\grosorRegla*`), espaciado global de listas (`\setlist`),
  fuente de la carátula (`\fuenteCaratula`) y la maquinaria que arma la lista
  de estudiantes de largo variable. No hace falta tocarlo al reusar la
  plantilla.
- **`config/figuras.tex`** — estilo de figuras: caption abajo, chico y a un
  solo espacio, más la macro `\figura[ancho]{archivo}{pie}{etiqueta}` que
  arma la figura centrada completa. Se `\input` **después** de
  `config/tablas.tex`, que es quien carga el paquete `caption`.
- **`figures/`** — recursos gráficos. `graphicspath` ya apunta aquí, así que
  las imágenes se referencian solo por nombre de archivo, sin ruta. Para
  insertarlas, usar `\figura` (ver `config/figuras.tex`).
- **`tables/`** — las tablas van en archivos separados, uno por tabla (p. ej.
  `tables/diagnostico.tex`), con el `\begin{table}...\end{table}` completo
  (caption arriba, label, y el entorno `tablaEstandar` en vez de `tabular`
  directo). Los capítulos las referencian con `\input{tables/nombre-tabla}`,
  igual que `figures/` para imágenes. El entorno `tablaEstandar{colspec}`
  (definido en `config/tablas.tex`) ya mete `\toprule`/`\bottomrule` y evita
  barras verticales en el column spec; cada tabla solo pone el encabezado
  con `\encabezadoTabla{...}`, un `\midrule` antes del cuerpo, y las filas.
  Cambiar el estilo global (reglas, espaciado, etc.) es editar
  `config/tablas.tex` una sola vez — no tocarlo al reusar la plantilla, y no
  repetir `\toprule`/`\bottomrule` a mano en las tablas.
- **`referencias.bib`** — fuentes bibliográficas, citadas desde cualquier
  sección con `\cite{clave}` (por ejemplo `\cite{lamport1994latex}`).

## Reglas de redacción (estilo humano, anti IA)

Aplican a **todo texto que escribas o edites en `chapters/`**, y también a
pies de tabla y figura. El objetivo es que el informe se lea como escrito
por una persona experta, no por un modelo. Elimina los tics de IA, el
relleno corporativo y las fórmulas robóticas: escribe de forma natural y
directa.

**Reglas obligatorias:**

1. **Cero rayas.** Nunca uses raya (—) ni semirraya (–), tampoco sus
   equivalentes LaTeX `---` y `--` en texto corrido. Usa comas, puntos o
   paréntesis. (Los guiones de división de palabra y los rangos numéricos
   escritos con `--` dentro de tablas o rangos de página sí valen.)
2. **Verbos directos.** Nada de rodeos para evitar el verbo copulativo
   ("funciona como", "se constituye en", "representa", "cuenta con",
   "se erige"). Usa verbos simples: *es*, *son*, *tiene*, *hace*.
3. **Sin profundidad falsa.** Corta el relleno de gerundios y participios
   (*destacando*, *garantizando*, *permitiendo*, *subrayando*,
   *evidenciando*) y los adjetivos de relleno (*vibrante*, *crucial*,
   *fundamental*, *clave*, *robusto*, *integral*, *profundizar*,
   *testimonio*, *entramado*, *panorama*, *en el mundo actual*).
4. **Sin muletillas de IA.** Evita la regla de tres (enumerar siempre tres
   elementos por costumbre), los anuncios de lo que vas a decir ("veamos a
   continuación", "cabe destacar", "es importante mencionar", "en resumen"),
   la propaganda y los cierres con moraleja.
5. **Formato limpio.** Comillas rectas o `\enquote{...}`, nunca comillas
   tipográficas pegadas a mano. Sin emojis, sin negritas por todas partes y
   sin mayúscula inicial en cada palabra de un título.

**Ejecución:** conserva la estructura y el significado, varía el largo de
las oraciones de forma natural y enuncia los hechos sin adornos. Si un
párrafo no aporta información, bórralo en vez de rellenarlo.

## Ejemplo de tabla (referencia rápida de sintaxis)

```latex
\begin{table}[H]
  \centering
  \caption{Ejemplo de tabla.}
  \label{tab:ejemplo}
  \begin{tablaEstandar}{llr}
    \encabezadoTabla{Archivo} & \encabezadoTabla{Rol} & \encabezadoTabla{Estado} \\
    \midrule
    main.tex & Raiz & 100\% \\
    preambulo.tex & Configuracion & 100\% \\
    chapters/ & Contenido & 100\% \\
  \end{tablaEstandar}
\end{table}
```

El archivo real está en `tables/ejemplo-tabla.tex`. Para figuras la
convención es la inversa en un punto: el `\caption` va **abajo** del
`\includegraphics` (ver `chapters/05-desarrollo/analisis.tex`).

## Compilación

Receta real configurada en `.vscode/settings.json`:
`pdflatex -> biber -> pdflatex x2` (no usa latexmk ni Tectonic; los comandos
se invocan por nombre, sin rutas absolutas, para que funcione en cualquier
máquina). Por CLI, `./compilar.sh` replica esa misma secuencia.

Advertencia conocida: `compilar.sh` detecta errores buscando `^! ` en el log
y puede reportar "Listo" con un PDF incompleto. Ante cualquier duda, revisar
`build/main.log`.

Todos los archivos auxiliares (`.aux`, `.log`, `.bbl`, `.bcf`, `.blg`,
`.out`, `.run.xml`, `.toc`, `.synctex.gz`) se generan dentro de `build/`, para
no ensuciar la raíz del proyecto. El PDF final se copia a la raíz
(`main.pdf`) al terminar la compilación; `build/` es descartable, se puede
borrar en cualquier momento sin perder nada.

## Siguientes pasos al reusar la plantilla

El checklist completo está en `README.md`. En resumen: reemplaza los datos de
`config/metadata.tex` (incluidos los `\estudiante{}`), reemplaza el contenido
de ejemplo de `chapters/`, cambia `figures/logo.png` y borra
`figures/ejemplo-figura.png` y `tables/ejemplo-tabla.tex`, y registra las
fuentes nuevas en `referencias.bib`. La estructura
modular permite que el documento crezca sin convertir `main.tex` en un
archivo difícil de mantener.
