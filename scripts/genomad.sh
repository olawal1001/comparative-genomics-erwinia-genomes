#!/bin/sh -l
#SBATCH --job-name genomad
#SBATCH --partition=fat
#SBATCH --mem=1000G
#SBATCH --time=2-00:00:00
#SBATCH --output=/work/%u/%x-%A-%a.log
#SBATCH --cpus-per-task=8
#SBATCH --time=00:25:00
#SBATCH --array=0-524 
source /vast/groups/VEO/tools/anaconda3/etc/profile.d/conda.sh && conda activate genNomad_v20230721
genomad end-to-end --cleanup --splits 8 /work/li96qos/Arctic_soils/genomes genomad_output /veodata/03/databases/geNomad/v1.3
