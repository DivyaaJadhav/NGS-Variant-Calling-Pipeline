#!/bin/bash

#----------------------------------------
# Step 3: Trimming using Trimmomatic
#----------------------------------------

# Load configuration
source "$(dirname "$0")/../config/config.sh"

# Create trim output directory
mkdir -p "$TRIMMED_READS"

# Run Trimmomatic on paired-end reads
java -jar "$TRIMMOMATIC" PE \
    "$RAW_READS"/SAMPLE_1.fastq.gz \
    "$RAW_READS"/SAMPLE_2.fastq.gz \
    "$TRIMMED_READS"/SAMPLE_1_paired.fastq.gz \
    "$TRIMMED_READS"/SAMPLE_1_unpaired.fastq.gz \
    "$TRIMMED_READS"/SAMPLE_2_paired.fastq.gz \
    "$TRIMMED_READS"/SAMPLE_2_unpaired.fastq.gz \
    ILLUMINACLIP:"$ADAPTERS":2:30:10 \
    LEADING:3 \
    TRAILING:3 \
    SLIDINGWINDOW:4:15 \
    MINLEN:50

# Create FastQC output directory after trimming
mkdir -p "$FASTQC_AFTER"

# Re-run FastQC on trimmed paired reads
"$FASTQC" \
    "$TRIMMED_READS"/SAMPLE_1_paired.fastq.gz \
    -o "$FASTQC_AFTER"
