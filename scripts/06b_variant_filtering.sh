#!/bin/bash

# Step 5d: Variant Filtering using BCFtools

# Count mutations before filtering
cat /path/to/freebayes/variants_2L.vcf | grep -v "#" | wc -l

# Filter variants based on minimum read depth
bcftools view -i 'MIN(FMT/DP)>5' \
/path/to/freebayes/variants_2L.vcf \
> /path/to/freebayes/variants_2L_DP.vcf

# Select homozygous variants
bcftools view -g ^het \
/path/to/freebayes/variants_2L_DP.vcf \
> /path/to/freebayes/variants_2L_DP_Hom.vcf

# Extract variant information
bcftools query \
-f '%CHROM\t%POS\t%REF\t%ALT\tGT:[\t%GT]\tDP:[\t%DP]\n' \
/path/to/freebayes/variants_2L_DP_Hom.vcf \
> /path/to/freebayes/variants_2L_modified.vcf

# Count mutations after filtering
cat /path/to/freebayes/variants_2L_modified.vcf | grep -v "#" | wc -l
