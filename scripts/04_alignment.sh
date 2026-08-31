#!/bin/bash

#----------------------------------------
# Step 4: Alignment using BWA-MEM
#----------------------------------------

# Load configuration
source "$(dirname "$0")/../config/config.sh"

# Create alignment output directory
mkdir -p "$ALIGNMENT_DIR"

# Index reference genome
bwa index "$REFERENCE_GENOME"

# Mapping using BWA-MEM
bwa mem \
    -t "$THREADS" \
    -R '@RG\tID:SAMPLE\tSM:SAMPLE' \
    "$REFERENCE_GENOME" \
    "$TRIMMED_READS"/SAMPLE_1_paired.fastq.gz \
    "$TRIMMED_READS"/SAMPLE_2_paired.fastq.gz \
    > "$ALIGNMENT_DIR"/SAMPLE.sam

# Convert SAM to sorted BAM
samtools sort \
    -o "$ALIGNMENT_DIR"/SAMPLE.sorted.bam \
    "$ALIGNMENT_DIR"/SAMPLE.sam

# Index sorted BAM
samtools index "$ALIGNMENT_DIR"/SAMPLE.sorted.bam
