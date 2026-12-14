#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$(mktemp -d)"
trap 'rm -rf "$build_dir"' EXIT

cd "$repo_root"
mkdir -p files

# Use a temporary output directory so TeX auxiliary files never clutter files/.
for _pass in 1 2; do
  pdflatex \
    -interaction=nonstopmode \
    -halt-on-error \
    -file-line-error \
    -jobname=SaurabhParkar_CV \
    -output-directory="$build_dir" \
    main.tex
done

install -m 0644 "$build_dir/SaurabhParkar_CV.pdf" files/SaurabhParkar_CV.pdf
