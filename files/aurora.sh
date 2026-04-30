#!/bin/bash
#PBS -l select=1
#PBS -l walltime=01:00:00
#PBS -q prod
#PBS -l filesystems=flare
#PBS -e output
#PBS -o output

### Shell scripting
module use /soft/compilers/oneapi/2025.3.0/modulefiles
module load oneapi/public/2025.3.0
export SYCL_CACHE_PERSISTENT=1
export SYCL_CACHE_THRESHOLD=0
cd ${PBS_O_WORKDIR}
date; hostname; git branch --show-current
pwd=`pwd`
cd $(pwd)/AUTOTEST
echo -e "Current directory: $(pwd)"

### Launch parallel executable
./cleantest.sh
./test.sh ./machine-aurora.sh ../src

date;
echo 'Done'
