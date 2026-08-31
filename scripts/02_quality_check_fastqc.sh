#!/bin/bash

#----------------------------------------
# Step 2: Quality Control using FastQC
#----------------------------------------

# Load configuration
source "$(dirname "$0")/../config/config.sh"

# Create output directory for quality reports before trimming
mkdir -p "$FASTQC_BEFORE"

# Run FastQC on raw sequencing reads
"$FASTQC" "$RAW_READS"/*.fastq.gz \
    -o "$FASTQC_BEFORE"
