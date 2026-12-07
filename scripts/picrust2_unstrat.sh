#!/bin/sh
#SBATCH --partition=shen
#SBATCH --job-name=picrust2-unstrat
#SBATCH --output=%x_%j.out
#SBATCH --error=%x_%j.err
#SBATCH --mail-type=ALL
#SBATCH --mail-user=lillian.l.brown@wsu.edu
#SBATCH --time=2-00:00:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem-per-cpu=16G

module load miniconda3

# Prevent user-installed packages from overriding Conda packages
export PYTHONNOUSERSITE=1

export PATH="/home/lillian.l.brown/.conda/envs/picrust2-new/bin:$PATH"
hash -r

PYTHON="/home/lillian.l.brown/.conda/envs/picrust2-new/bin/python"

# Verify Python and pandas
"$PYTHON" -c "import sys, pandas; print('Python:', sys.executable); print('Pandas version:', pandas.__version__); print('Pandas path:', pandas.__file__)"

"$PYTHON" -c "import picrust2; print(picrust2.__file__)"

cd /home/lillian.l.brown/lab_data/personal/Lily/rawData/shenlab/PiCrust2_materials/picrust2-2.6.3-new

rm -rf picrust2_out_pipeline_chkn2

"$PYTHON" /home/lillian.l.brown/lab_data/personal/Lily/rawData/shenlab/PiCrust2_materials/picrust2-2.6.3-new/scripts/picrust2_pipeline.py \
  -s /home/lillian.l.brown/lab_data/personal/Lily/rawData/shenlab/Dada2_Figures_Chickens/unsubsampled_run/seqs_15sample_unsub.fna \
  -i /home/lillian.l.brown/lab_data/personal/Lily/rawData/shenlab/Dada2_Figures_Chickens/unsubsampled_run/feature_table_15sample_unsub.tsv \
  -o picrust2_out_pipeline_chkn2 \
  -p 8 --verbose
  
# seqs_unsub.fna is fasta file of unique sequences from seqtab.nochim
# feature_table_unsub.tsv is abundance table from seqtab.nochim
