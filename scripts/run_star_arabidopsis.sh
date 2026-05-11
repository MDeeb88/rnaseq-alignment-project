#!/bin/bash

STAR \
  --runThreadN 8 \
  --genomeDir star_indices/arabidopsis \
  --readFilesIn \
    data/bam/reads_R1.fasta \
    data/bam/reads_R2.fasta \
  --outSAMtype BAM SortedByCoordinate \
  --outFileNamePrefix alignments/arabidopsis/arabidopsis_

samtools view \
  -b \
  -q 30 \
  alignments/arabidopsis/arabidopsis_Aligned.sortedByCoord.out.bam \
  > alignments/arabidopsis/arabidopsis_q30.bam

samtools index alignments/arabidopsis/arabidopsis_q30.bam

bamCoverage \
  -b alignments/arabidopsis/arabidopsis_q30.bam \
  -o bigwig/arabidopsis_q30.bw
