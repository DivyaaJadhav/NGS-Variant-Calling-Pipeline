cd ~/NGS-Variant-Calling-Pipeline

cat > docs/06_visualization_igv.md <<'EOF'
# Visualization Using IGV

## Overview

Integrative Genomics Viewer (IGV) is used to visually inspect sequencing alignments and identified variants.

## Files Required

The following files are loaded into IGV:

- Reference genome
- Sorted BAM file
- BAM index file
- Filtered VCF file

## Reference Genome

```text
Drosophila_melanogaster.BDGP6.46.dna.toplevel.fa
