#!/bin/bash

# Step 7: Visualization using IGV

# IGV is used to visually inspect:
# 1. Reference genome
# 2. Duplicate-removed BAM file
# 3. BAM index file
# 4. Filtered VCF file

echo "Step 7: Open IGV and load the following files:"
echo "Reference genome: reference/Drosophila_melanogaster.BDGP6.46.dna.toplevel.fa"
echo "BAM file: remove_duplicates/SAMPLE_RM.bam"
echo "BAM index: remove_duplicates/SAMPLE_RM.bam.bai"
echo "VCF file: freebayes/variants_2L_modified.vcf"

echo "Navigate to chromosome 2L and inspect the identified variants."
