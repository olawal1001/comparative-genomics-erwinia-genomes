#!/bin/bash
#Author: Rilwan Lawal
#Purpose: To move aligned virus genomes to a single folder.
#Dependences use BASH

echo "Start proscessing"
find /work/li96qos/comparative-genomics-erwinia-genomes/results/GC*  -name "*_virus.fna" > predicted.viruses.txt
#Create an alignment file

mkdir /work/li96qos/comparative-genomics-erwinia-genomes/results/predicted_virus_genomes

filename='predicted.viruses.txt'
while read i;
  do
     echo "$i"
        M=$(echo ${i} | sed "s/.genomad*.*//g")
        S=$(echo ${M} | sed "s/GCEF_MGs/GCEF_MGs\\/predicted_virus_genomes/g")
        #F=$(echo ${i} | sed "s/fna/fna\\.gz/g")
      echo "$S"
      cp  "$i" "$S".viruses.fasta
done<"$filename"
cd /work/li96qos/comparative-genomics-erwinia-genomes/results/predicted_virus_genomes

awk '/^>/ {print $0 "|" FILENAME; next} 1' *.fasta > viromes.combined.fa


 mmseqs easy-cluster viromes.combined.fa clusterRes_Viromes tmp --min-seq-id 0.95 -c 0.85 --cov-mode 1


echo "All complete"
