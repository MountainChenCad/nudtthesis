#!/usr/bin/env bash
set -eu
cd -- "$(dirname -- "$0")"
case "${1:-build}" in
    build) ;;
    clean)
        if [[ -d Tmp ]]; then
            latexmk -C -outdir=Tmp Thesis.tex
            find Tmp -type f \( -name '*.aux' -o -name 'Thesis.bbl' -o -name 'Thesis.thm' \) -delete
        fi
        exit 0
        ;;
    *) echo "Usage: $0 [build|clean]" >&2; exit 2 ;;
esac
mkdir -p Tmp/Tex
latexmk -xelatex -outdir=Tmp -interaction=nonstopmode -halt-on-error -file-line-error Thesis.tex
cp -- Tmp/Thesis.pdf Thesis.pdf
