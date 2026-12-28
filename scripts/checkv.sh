#!/usr/bin/env bash
#SBATCH --job-name=checkv
#SBATCH --output=/work/%u/%x-%A-%a.log
#SBATCH --cpus-per-task=8
#SBATCH --time=00:25:00
#SBATCH --array=0-99%20
#SBATCH --mem-per-cpu=5G

source /vast/groups/VEO/tools/anaconda3/etc/profile.d/conda.sh && conda activate checkv_v1.0.1 
 

mapfile -t FILES < <(find /work/li96qos/comparative-genomics-erwinia-genomes/results/genomad -type f -name "*.fna" | sort)
FILE="${FILES[$SLURM_ARRAY_TASK_ID]}"

OUTDIR="/work/li96qos/comparative-genomics-erwinia-genomes/results/checkv_${SLURM_ARRAY_TASK_ID}"
mkdir -p "$OUTDIR"


checkv end_to_end \
 --input "$FILE" \
  --t 8 \
  --output-directory "$OUTDIR" \
  --d /veodata/03/databases/checkv/v1.5
