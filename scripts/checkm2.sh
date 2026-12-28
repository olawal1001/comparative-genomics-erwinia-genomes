#!/usr/bin/env bash
#SBATCH --job-name=checkm2
#SBATCH --output=/work/%u/%x-%A-%a.log
#SBATCH --cpus-per-task=8
#SBATCH --time=00:25:00
#SBATCH --array=0-99%20
#SBATCH --mem-per-cpu=5G

module purge
module load Conda/24.3.0
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate checkm2

mapfile -t FILES < <(find /work/li96qos/Arctic_soils/genomes -type f -name "*.fna" | sort)
FILE="${FILES[$SLURM_ARRAY_TASK_ID]}"

OUTDIR="/work/li96qos/comparative-genomics-erwinia-genomes/results/checkm2_${SLURM_ARRAY_TASK_ID}"
mkdir -p "$OUTDIR"

checkm2 predict \
  --threads "${SLURM_CPUS_PER_TASK}" \
  --input "$FILE" \
  --output-directory "$OUTDIR"
