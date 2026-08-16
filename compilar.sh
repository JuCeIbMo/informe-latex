#!/usr/bin/env bash
# Compila un documento LaTeX del proyecto con la receta:
# pdflatex -> biber (si hay bibliografía) -> pdflatex x2
#
# Todos los archivos auxiliares (.aux, .log, .bbl, .bcf, .toc, .synctex.gz,
# ...) se generan en build/. El PDF final se copia a la raíz del proyecto.
#
# Uso:
#   ./compilar.sh            # compila main.tex
#   ./compilar.sh main       # idem
#   ./compilar.sh solicitud-visita

set -euo pipefail
cd "$(dirname "$0")"

DOC="${1:-main}"
BUILD_DIR="build"

if [ ! -f "$DOC.tex" ]; then
  echo "No existe $DOC.tex" >&2
  exit 1
fi

mkdir -p "$BUILD_DIR"

run_pdflatex() {
  if ! pdflatex -synctex=1 -interaction=nonstopmode -file-line-error \
      -output-directory="$BUILD_DIR" "$DOC.tex" \
      | tee "$BUILD_DIR/$DOC.compile.log" | grep -E '^(!|.*:[0-9]+:)' ; then
    :
  fi
  if grep -q '^! ' "$BUILD_DIR/$DOC.compile.log"; then
    echo "==> Error de LaTeX. Revisa $BUILD_DIR/$DOC.log o $BUILD_DIR/$DOC.compile.log" >&2
    exit 1
  fi
}

echo "==> [1/3] pdflatex $DOC.tex"
run_pdflatex

if [ -f "$BUILD_DIR/$DOC.bcf" ]; then
  echo "==> [2/3] biber $DOC"
  biber "$BUILD_DIR/$DOC"

  echo "==> [3/3] pdflatex $DOC.tex (x2)"
  run_pdflatex
  run_pdflatex
else
  echo "==> Sin bibliografía detectada, una segunda pasada de pdflatex basta."
  run_pdflatex
fi

rm -f "$BUILD_DIR/$DOC.compile.log"
cp "$BUILD_DIR/$DOC.pdf" "$DOC.pdf"
echo "==> Listo: $DOC.pdf (auxiliares en $BUILD_DIR/)"
