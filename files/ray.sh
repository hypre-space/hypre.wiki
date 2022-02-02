#!/bin/bash

### LSF syntax
#BSUB -nnodes 4                   #number of nodes
#BSUB -W 240                      #walltime in minutes
#BSUB -G guests                   #account
#BSUB -e hypre_errors.txt         #stderr
#BSUB -o hypre_output.txt         #stdout
#BSUB -J hypre_ray                #name of job
#BSUB -q pbatch                   #queue to use

### Shell scripting
date; hostname; git branch --show-current
echo -n 'JobID is '; echo $LSB_JOBID
pwd=`pwd`
cd $(pwd)/AUTOTEST

module load xl

### Launch parallel executable
./test.sh ./machine-ray.sh ../src

echo 'Done'

#how to submit
#bsub < ray.sh
