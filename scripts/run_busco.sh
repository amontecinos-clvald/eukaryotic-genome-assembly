#!/usr/bin/env bash
set -euo pipefail
# Use a public reference and an installed lineage; no data is bundled.
: "${1:?public genome FASTA}" "${2:?BUSCO lineage directory}" "${3:?output directory}"
genome=$(realpath "$1"); lineage=$(realpath "$2"); mkdir -p "$3"; out=$(realpath "$3")
busco -i "$genome" -m genome -l "$lineage" --offline -o busco --out_path "$out" --download_path "$out/downloads" --cpu "${THREADS:-4}"
