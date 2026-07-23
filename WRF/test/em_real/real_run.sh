#PBS -N real
#PBS -l nodes=1:ppn=4
#PBS -l walltime=100:00:00
#PBS -j oe



PBS_O_WORKDIR=/public/home/zhouxu/WORK/model_code/WRF4.0/WRF4.0_TP_V2/WRF_3d_new_GPDF/test/em_real
cd $PBS_O_WORKDIR
echo Work Directory:                       $PWD
echo Start Time:                           `date` | tee -a real.log
echo This job runs on the following node:
NPROCS=`wc -l<$PBS_NODEFILE`
cat $PBS_NODEFILE
ulimit -s unlimited
mpirun -np $NPROCS -hostfile $PBS_NODEFILE  ./real.exe 2>1 | tee -a real.log
echo End Time:                             `date` | tee -a real.log
