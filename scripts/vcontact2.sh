#!/bin/bash -l
#SBATCH --job-name=vcontact2
#SBATCH --partition=standard
#SBATCH --cpus-per-task=8
#SBATCH --time=00:25:00
#SBATCH --mem=5G
#SBATCH --output=/work/%u/%x-%A-%a.log

# Activate environment
source /vast/groups/VEO/tools/anaconda3/etc/profile.d/conda.sh
conda activate vcontact2_p310

# Directories
WORKDIR="/work/li96qos/comparative-genomics-erwinia-genomes/scripts"
OUTDIR="/work/li96qos/comparative-genomics-erwinia-genomes/results"
PROTEINS="$OUTDIR/viral_proteins.faa"
GENE_MAP="$OUTDIR/final_gene_to_genome.csv"

# Run vConTACT2
vcontact2 \
   --raw-proteins $PROTEINS \
   --rel-mode Diamond \
   --proteins-fp $GENE_MAP \
   --db None \
   --pcs-mode MCL \
   --vcs-mode ClusterONE \
   --c1-bin /home/groups/VEO/tools/cluster_one/v1.0/cluster_one-1.0.jar \
   --output-dir $OUTDIR \
   -t 8
