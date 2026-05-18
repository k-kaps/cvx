#!/usr/bin/env bash

# DESCRIPTION:
#   Compile all the TeX files for proofs into PDF files

mapfile -t chapters < <(find . -mindepth 1 -maxdepth 1 -type d)

for ch in "${chapters[@]}"; do
    echo "Processing directory: $ch"

    mkdir -p "$ch/compiled"

    mapfile -t tex_files < <(find "$ch" -maxdepth 1 -type f -name "*.tex")

    for tex_file in "${tex_files[@]}"; do
        echo "Compiling $tex_file..."

        dir=$(dirname "$tex_file")
        file=$(basename "$tex_file")

        (
            cd "$dir"
            pdflatex -interaction=nonstopmode "$file" >/dev/null

            pdf="${file%.tex}.pdf"

            if [[ -f "$pdf" ]]; then
                mv "$pdf" compiled/
            fi
        )

        echo "$tex_file compiled!"
    done

    echo "Cleaning up auxiliary files..."

    find "$ch" -type f \( \
        -name "*.aux" -o \
        -name "*.log" -o \
        -name "*.out" -o \
        -name "*.toc" \
    \) -delete

    echo "Done with $ch"
done