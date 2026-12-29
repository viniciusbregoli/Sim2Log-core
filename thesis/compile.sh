#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build
compile() {
    pdflatex -halt-on-error -interaction=nonstopmode -output-directory=build tcc.tex
}
compile
bibtex build/tcc
compile
compile
compile
