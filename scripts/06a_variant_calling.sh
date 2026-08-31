#!/bin/bash

# Step 5c: Variant Calling using FreeBayes

# Create variant calling directory
mkdir -p /path/to/freebayes

# Run FreeBayes variant calling
/path/to/tools/whole_genome/tools/freebayes/build/freebayes \
-f /path/to/reference/Drosophila_melanogaster.BDGP6.46.dna.toplevel.fa \
-r 2L \
/path/to/remove_duplicates/*.bam \
> /path/to/freebayes/variants_2L.vcf
