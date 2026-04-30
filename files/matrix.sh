#!/bin/bash
#SBATCH -t 10:00:00
#SBATCH -p pbatch
#SBATCH -J hypre
#SBATCH -o machine-matrix.out
#SBATCH -e machine-matrix.err
#SBATCH -N 1
#SBATCH -G 4
#SBATCH --exclusive

### Shell scripting
date; hostname; git branch --show-current
pwd=`pwd`
cd $(pwd)/AUTOTEST
echo -e "Current directory: $(pwd)"

### Launch parallel executable
./test.sh ./machine-matrix.sh ../src

date;
echo 'Done'
