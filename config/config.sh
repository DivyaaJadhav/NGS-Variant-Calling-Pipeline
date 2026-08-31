#!/bin/bash

# ==========================================
# SDA NGS VARIANT CALLING PIPELINE
# CONFIGURATION FILE
# ==========================================

# Project directory
PROJECT_DIR="$HOME/NGS-Variant-Calling-Pipeline"

# ------------------------------------------
# Input directories
# ------------------------------------------

RAW_READS="$PROJECT_DIR/raw_reads"
TRIMMED_READS="$PROJECT_DIR/trim"

# ------------------------------------------
# Quality Control
# ------------------------------------------

FASTQC_DIR="$PROJECT_DIR/fastqc"
FASTQC_BEFORE="$FASTQC_DIR/before"
FASTQC_AFTER="$FASTQC_DIR/after"

# ------------------------------------------
# Alignment
# ------------------------------------------

ALIGNMENT_DIR="$PROJECT_DIR/mapping"

# ------------------------------------------
# Duplicate processing
# ------------------------------------------

REMOVE_DUPLICATES_DIR="$PROJECT_DIR/remove_duplicates"

# ------------------------------------------
# Variant calling
# ------------------------------------------

VARIANT_DIR="$PROJECT_DIR/freebayes"

# ------------------------------------------
# Annotation
# ------------------------------------------

ANNOTATION_DIR="$PROJECT_DIR/annotation"

# ------------------------------------------
# Tools
# ------------------------------------------

TOOLS_DIR="$PROJECT_DIR/tools"

FASTQC="$TOOLS_DIR/FastQC/fastqc"

TRIMMOMATIC="$TOOLS_DIR/Trimmomatic-0.36/trimmomatic-0.36.jar"

ADAPTERS="$TOOLS_DIR/Trimmomatic-0.36/adapters/TruSeq3-PE.fa"

PICARD="$TOOLS_DIR/picard/build/libs/picard.jar"

# ------------------------------------------
# Reference Genome
# ------------------------------------------

REFERENCE_DIR="$PROJECT_DIR/reference"

REFERENCE_GENOME="$REFERENCE_DIR/Drosophila_melanogaster.BDGP6.46.dna.toplevel.fa"

# ------------------------------------------
# Pipeline settings
# ------------------------------------------

THREADS=6

CHROMOSOME="2L"
