#!/bin/bash

#--------------------------------------------
# SDA NGS VARIANT CALLING PIPELINE
# MODULE 1: DATA DOWNLOAD
# BioProject: PRJNA315172
#--------------------------------------------
# Usage:
# bash scripts/01_data_download.sh SRR_ACCESSION

# Check if an accession was provided
if [ -z "$1" ]; then
    echo "Usage: bash scripts/01_data_download.sh SRR_ACCESSION"
    exit 1
fi

SAMPLE=$1

# Create directory for raw sequencing reads
mkdir -p raw_reads

# Download paired-end sequencing reads
fastq-dump \
    --split-files \
    --gzip \
    --outdir raw_reads \
    "$SAMPLE"

echo "Download completed successfully for $SAMPLE"
