#!/bin/bash

#---CONFIG---

INDEX="yeast_index"
THREADS=4
OUTDIR="output"
LOGDIR="logs"

mkdir -p "$OUTDIR"
mkdir -p "$LOGDIR"

echo "Pipeline started at $(date)"> "$LOGDIR/pipeline.log"

#------LOOP------

for file in *_1.fastq
do 
   sample=${file%_1.fastq}
   mate=${sample}_2.fastq
   sample_out="$OUTDIR/$sample"
  
   echo "Processing $sample at $(date)" >> "$LOGDIR/pipeline.log"

#Check if mate exists

   if [ ! -f "$mate" ]; then
     echo "Skipping $sample (already processed)" >> "$LOGDIR/pipeline.log"
     continue
   fi

   mkdir -p "$sample_out"
   
   salmon quant \
       -i "$INDEX" \
       -l A\
       -1 "$file" \
       -2 "$mate" \
       -p "$THREADS" \
       -o "$sample_out" \
       >> "$LOGDIR/pipeline.log" 2>&1

  if [ $? -ne 0 ]; then
     echo "Failed: $sample" >> "$LOGDIR/pipeline.log"
     continue
  fi

  echo "Completed $sample" >> "$LOGDIR/pipeline.log"

done

echo "Pipeline completed at $(date)" >> "$LOGDIR/pipeline.log"  
