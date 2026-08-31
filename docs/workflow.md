# Workflow

## NGS Variant Calling Pipeline

The workflow consists of the following major steps:

```text
Data Download
     ↓
Quality Control - FastQC
     ↓
Trimming - Trimmomatic
     ↓
Alignment - BWA-MEM
     ↓
Mark Duplicates - Picard
     ↓
Remove Duplicates
     ↓
Variant Calling - FreeBayes
     ↓
Variant Filtering - BCFtools
     ↓
Visualization - IGV
     ↓
Variant Annotation - VEP
