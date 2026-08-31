#!/bin/bash

# ==========================================
# NGS VARIANT CALLING PIPELINE
# ==========================================

# Step 1: Data Download
bash scripts/01_data_download.sh "$1"

# Step 2: Quality Control
bash scripts/02_quality_check_fastqc.sh

# Step 3: Trimming
bash scripts/03_trimming_trimmomatic.sh

# Step 4: Alignment
bash scripts/04_alignment.sh

# Step 5a: Mark Duplicates
bash scripts/05a_mark_duplicates.sh

# Step 5b: Remove Duplicates
bash scripts/05b_remove_duplicates.sh

# Step 6a: Variant Calling
bash scripts/06a_variant_calling.sh

# Step 6b: Variant Filtering
bash scripts/06b_variant_filtering.sh

# Step 7: Visualization
bash scripts/07_visualization_igv.sh

# Step 8: Variant Annotation
bash scripts/08_annotation_vep.sh
