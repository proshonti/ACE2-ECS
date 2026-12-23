# ACE2-ECS
This is the repository for my second paper. Here I describe how I used the ACE2 climate emulator to predict the December storminess in East China Sea. We do two experiments. First We want to see if La Nina is affecting the wind speed in East China Sea. Then we see if SAM is affecting the wind speed in the East China Sea.

**Author: Proshonni Aziz**
# Making the Initial condition
Execute the file by 

> ./make_all_ic.sh
> 
if you want to make an initial condition for a specific year, you need to change the loop inside the code. This file uses make_ic.sh and ace2_mkinitial. The initial condition will be created. For some reason, they run in only csh environment.

# Making the Perturbed Forcings
Execute the file by

> python make_perturbed_forcing-CORRECTED.py

This file adds the La Nina sea surface temperature anomaly to a specific month. The SST anomaly file is called "lanina_composite_sst_anomaly.nc". This dataset contains the composite from the five strongest La Nina events.

# Running the ACE2 model
Execute the file by

> sbatch run_all_years.sh

Check the progress by:

> squeue -u g260239

This file uses the necessary forcing files by execite set_forcing.sh inside the command. Then it uses the script my_inference_config_all.yaml. This script is the main script for running the model. It uses the initial condition, forcings. We gotta look out for which initial condition it's using and the starting time.

>n_forward_steps: 124

>initial_condition:

>  *path: /work/gg0304/g260239/datasets/ACE2/INITIAL/ic_YEAR_dec.nc*

>  start_indices:

>    times:

>      - "YEAR-12-01T00:00:00"
>
The script will create outputs files in the output directory. To create plots from the outputs, use the jupyter notebook I added, ACE2_ECS_LANINA_visualization.ipynb.

The model will only run if you have the environment set up. In here I just provided how to run it after you have the environment set up. To set up the environment, you need to follow the ACE and ACE2 original script. https://github.com/ai2cm/ace

  
