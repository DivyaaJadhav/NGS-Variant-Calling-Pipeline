#!/bin/bash

# Step 5a: Mark Duplicates using Picard

# Mark duplicate reads
java -jar /path/to/tools/picard/build/libs/picard.jar MarkDuplicates \
-I /path/to/mapping/SAMPLE.sorted.bam \
-O /path/to/mapping/SAMPLE_marked.bam \
-M /path/to/mapping/marked_dup_metrics.txt
