#!/bin/bash

##### These lines are for Slurm
#SBATCH -N 2                      #number of nodes
#SBATCH -J hypre_tioga            #name of job
#SBATCH -t 2:00:00                #walltime
#SBATCH -p pdebug                 #queue to use
#SBATCH -A guests                 #account
#SBATCH -o hypre_output.txt       #stdout
#SBATCH -e hypre_errors.txt       #stderr

### Shell scripting
date; hostname; git branch --show-current
echo -n 'JobID is '; echo $LSB_JOBID
pwd=`pwd`
cd $(pwd)/AUTOTEST

module load rocm

### Launch parallel executable
./test.sh ./machine-tioga.sh ../src

echo 'Done'

#how to submit
# sbatch tioga.sh
