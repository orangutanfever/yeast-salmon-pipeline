# Yeast RNA-seq Salmon Pipeline

## Overview
Automated paired-end RNA-seq quantification pipeline using Salmon.

## Features
- Paired-end detection
- Automatic sample looping
- Per-sample output folders
- Skip already processed samples
- Logging
- Failure handling

## Requirements
- Conda
- Salmon (bioconda)
- Yeast transcriptome FASTA

## Environment Setup
conda create -n rnaseq salmon -c bioconda -c conda-forge
conda activate rnaseq

## Reference Preparation
 - salmon index -t Saccharomyces_cerevisiae.R64-1-1.cdna.all.fa -i yeast_index
 - SRR31334593_1.fastq
 - SRR31334593_2.fastq

## Usage
./salmon_pipeline.sh

## Output
output/<sample>/quant.sf

## Notes
Designed for batch processing of paired-end RNA-seq data.
