#!/bin/bash

#Submit this script with: sbatch myjob.slurm

#SBATCH --time=2-00:00:00   # job time limit
#SBATCH --nodes=1   # number of nodes
#SBATCH --ntasks-per-node=1   # number of tasks per node
#SBATCH --cpus-per-task=30   # number of CPU cores per task
#SBATCH --partition=standard   # partition
#SBATCH --mem=200G   # memory
#SBATCH -J "riptide"   # job name
#SBATCH --mail-user=ner22@duke.edu   # email address
#SBATCH --mail-type=END
#SBATCH --mail-type=FAIL
#SBATCH --constraint=rivanna   # cluster
#SBATCH --account=gutintelligencelab   # allocation name


# LOAD MODULES, INSERT CODE, AND RUN YOUR PROGRAMS HERE
source ~/.bashrc
export GRB_LICENSE_FILE="/home/cwa6zf/gurobi.lic"
module load miniforge
conda activate metabolicModelingEnv
cd /scratch/cwa6zf/CompEE
jupyter nbconvert --to script Metabolic_Modeling_05_13_26.ipynb
which python3
python3 Metabolic_Modeling_05_13_26.py
rm Metabolic_Modeling_05_13_26.py
conda deactivate

