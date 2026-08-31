#!/bin/bash

# Step 5b: Remove Duplicates using Picard

# Create output directory
mkdir -p /path/to/remove_duplicates

# Remove duplicate reads
java -jar /path/to/tools/picard/build/libs/picard.jar MarkDuplicates \
-I /path/to/mapping/SAMPLE.sorted.bam \
-O /path/to/remove_duplicates/SAMPLE_RM.bam \
-M /path/to/remove_duplicates/marked_dup_metrics.txt \
--REMOVE_DUPLICATES

# Index duplicate-removed BAM
samtools index \
/path/to/remove_duplicates/SAMPLE_RM.bam
