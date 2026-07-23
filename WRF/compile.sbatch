#!/bin/bash
#SBATCH -J NEW_compile
#SBATCH -n 1
#SBATCH -N 1
#SBATCH --exclusive
#SBATCH --ntasks-per-node=1
#SBATCH -o %j
#SBATCH -e %j


export I_MPI_PMI_LIBRARY=/opt/gridview/slurm/lib/libpmi.so
module load compiler/intel/intel-compiler-2019.5.281
module load mpi/intelmpi/2019.5.281
module load mathlib/zlib/1.2.8/intel
module load mathlib/szip/2.1.1/intel
module load mathlib/hdf5/1.8.20/intel
module load mathlib/netcdf/4.4.1/intel
srun ./compile em_real
