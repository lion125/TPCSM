#PBS -N wrf_3d_new
#PBS -l nodes=1:ppn=8
#PBS -j oe
#PBS -l walltime=50:00:00

PBS_O_WORKDIR=/public/home/zhouxu/WORK/model_code/WRF4.0/WRF4.0_TP_V2/WRF_TP_V3/WRF/test/em_real
cd $PBS_O_WORKDIR
echo Work Directory:                       $PWD
echo Start Time:                           `date` | tee -a wrf.log
echo This job runs on the following node:
NPROCS=`wc -l<$PBS_NODEFILE`
cat $PBS_NODEFILE
ulimit -s unlimited
mpirun -np $NPROCS -hostfile $PBS_NODEFILE  ./wrf.exe 2>1 | tee -a wrf.log
echo End Time:                             `date` | tee -a wrf.log
