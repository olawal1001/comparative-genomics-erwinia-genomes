#!/usr/bin/env bash
#SBATCH --job-name=defensefinder
#SBATCH --output=/work/%u/%x-%A-%a.log
#SBATCH --cpus-per-task=8
#SBATCH --time=00:25:00
#SBATCH --array=0-99%20
#SBATCH --mem-per-cpu=5G

source /vast/groups/VEO/tools/anaconda3/etc/profile.d/conda.sh && conda activate defensefinder
 
defense-finder update

mapfile -t FILES < <(find /work/li96qos/Arctic_soils/genomes -type f -name "*.fna" | sort)
FILE="${FILES[$SLURM_ARRAY_TASK_ID]}"

OUTDIR="/work/li96qos/comparative-genomics-erwinia-genomes/results/checkv_${SLURM_ARRAY_TASK_ID}"
mkdir -p "$OUTDIR"

defense-finder run genomes.faa
