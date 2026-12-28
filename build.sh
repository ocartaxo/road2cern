#!/usr/bin/env bash
set -euo pipefail

# Valores padrão
LATEX_DIR="latex"
OUTPUT_DIR="output"
TEX_FILE="main.tex"
ENGINE=""
ENGINE_FLAG=""
CLEAN=false

usage() {
  cat <<EOF
Uso: ./build.sh [opções]

Opções:
  -f, --file <arquivo>    Arquivo .tex dentro de $LATEX_DIR/ (padrão: main.tex)
  --pdflatex              Compila usando pdflatex (padrão)
  --lualatex              Compila usando lualatex
  --xelatex               Compila usando xelatex
  -c, --clean             Remove arquivos temporários de $OUTPUT_DIR/ após compilar
  -h, --help              Exibe esta ajuda

Exemplos:
  ./build.sh
  ./build.sh -f artigo.tex --lualatex --clean
  ./build.sh -f tcc.tex --xelatex -c
EOF
}

set_engine() {
  local chosen_engine="$1"
  local chosen_flag="$2"

  if [[ -n "$ENGINE" && "$ENGINE" != "$chosen_engine" ]]; then
    echo "Erro: especifique apenas um compilador (--pdflatex, --lualatex ou --xelatex)." >&2
    exit 1
  fi

  ENGINE="$chosen_engine"
  ENGINE_FLAG="$chosen_flag"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    -f|--file)
      if [[ -z "${2:-}" || "${2:-}" == -* ]]; then
        echo "Erro: a opção '$1' exige o nome de um arquivo .tex." >&2
        exit 1
      fi
      TEX_FILE="$2"
      shift 2
      ;;
    --pdflatex)
      set_engine "pdflatex" "-pdf"
      shift
      ;;
    --lualatex)
      set_engine "lualatex" "-lualatex"
      shift
      ;;
    --xelatex)
      set_engine "xelatex" "-xelatex"
      shift
      ;;
    -c|--clean)
      CLEAN=true
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Erro: opção desconhecida '$1'" >&2
      usage
      exit 1
      ;;
  esac
done

# Padrão caso nenhuma flag de compilador seja informada
if [[ -z "$ENGINE" ]]; then
  ENGINE="pdflatex"
  ENGINE_FLAG="-pdf"
fi

if ! command -v latexmk >/dev/null 2>&1; then
  echo "Erro: 'latexmk' não encontrado no PATH. Instale o pacote latexmk/TeX Live." >&2
  exit 1
fi

ROOT_DIR="$(pwd)"
ABS_LATEX_DIR="$ROOT_DIR/$LATEX_DIR"
ABS_OUTPUT_DIR="$ROOT_DIR/$OUTPUT_DIR"

# Normaliza caso o usuário passe "latex/arquivo.tex" em vez de "arquivo.tex"
TEX_REL="${TEX_FILE#"$LATEX_DIR/"}"
FULL_TEX_PATH="$ABS_LATEX_DIR/$TEX_REL"

if [[ ! -f "$FULL_TEX_PATH" ]]; then
  echo "Erro: arquivo não encontrado em '$FULL_TEX_PATH'" >&2
  exit 1
fi

mkdir -p "$ABS_OUTPUT_DIR"

echo "Compilando '$LATEX_DIR/$TEX_REL' com $ENGINE -> '$OUTPUT_DIR/'..."
latexmk "$ENGINE_FLAG" \
  -cd \
  -interaction=nonstopmode \
  -file-line-error \
  -synctex=1 \
  -outdir="$ABS_OUTPUT_DIR" \
  "$FULL_TEX_PATH"

JOB_NAME="$(basename "${FULL_TEX_PATH%.tex}")"

if [[ "$CLEAN" == true ]]; then
  echo "Removendo arquivos temporários de '$JOB_NAME' em '$OUTPUT_DIR/'..."
  latexmk -cd -c -outdir="$ABS_OUTPUT_DIR" "$FULL_TEX_PATH" >/dev/null 2>&1 || true

  EXTRA_EXTS=(
    aux log out toc lof lot fls fdb_latexmk
    synctex.gz bbl blg bcf run.xml nav snm vrb xdv
  )
  for ext in "${EXTRA_EXTS[@]}"; do
    rm -f "$ABS_OUTPUT_DIR/$JOB_NAME.$ext"
  done
fi

echo "Concluído: $OUTPUT_DIR/$JOB_NAME.pdf"
