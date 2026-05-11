# RNA-seq Alignment Project

This project extracts reads from a BAM file, builds STAR genome indices, aligns reads to reference genomes, filters alignments by MAPQ >= 30, and generates BigWig coverage files.

## Genomes

1. Arabidopsis thaliana TAIR10.1
2. Human T2T-CHM13v2.0

## Workflow

1. Extract FASTQ reads from BAM using samtools fastq
2. Build STAR genome index
3. Align reads with STAR
4. Filter BAM files using samtools view -q 30
5. Generate BigWig coverage using bamCoverage
