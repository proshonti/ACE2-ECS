#!/bin/bash
#BATCH --job-name=edujob
#SBATCH --partition=gpu
#SBATCH --gpus=1
#SBATCH --account=gg0304
#SBATCH --ntasks=1
#SBATCH --time=4:00:00
#SBATCH --output=edujob.o%j 
#SBATCH --error=edu_job.e%j

set -e

#for YEAR in $(seq 1965 1966); do
for YEAR in 1965; do

    echo "Processing ${YEAR}"

    # Create perturbed initial condition
    # python make_perturbed_ic_sh.py ${YEAR}

    # Set forcing files
    ./set_forcing.sh ${YEAR}

    # Generate config for this year
    sed "s/YEAR/${YEAR}/g" my_inference_config_all.yaml \
        > my_inference_config_all_${YEAR}.yaml

    # Run model
    python -m fme.ace.inference \
    my_inference_config_all_${YEAR}.yaml

    echo "Finished ${YEAR}"

done

echo "All years completed."