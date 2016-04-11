#!/bin/sh

destdir="./"
mkdir -p $destdir

dest='hdrvdp_video'

MATLAB_ROOT="/usr/groups/matlab/current"

host=`hostname`

hdrvdp_dir=../
MCC=$MATLAB_ROOT/bin/mcc
toolbox_dir=$HOME/projects/matlab_toolboxes

echo -n "Compiling ."
LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libstdc++.so.6 $MCC ${dest}.m \
    -m \
    -d $destdir \
    -v \
    -R -nodisplay \
    -I ${toolbox_dir}/hdrim \
    -I ${hdrvdp_dir} \
    -I ${hdrvdp_dir}/matlabPyrTools_1.4_fixed \
    -a ${hdrvdp_dir}/emission_spectra_ccfl-lcd.csv \
    -a ${hdrvdp_dir}/emission_spectra_crt.csv \
    -a ${hdrvdp_dir}/emission_spectra_led-lcd.csv \
    -a ${hdrvdp_dir}/d65.csv \
    -a ${hdrvdp_dir}/log_cone_smith_pokorny_1975.csv \
    -a ${hdrvdp_dir}/cie_scotopic_lum.txt \
    -a sp3Filters #> /dev/null

#sed -i "9s/^/# /" $destdir/run_${dest}.sh
#sed -i "14s/^/# /" $destdir/run_${dest}.sh
#sed -i "16s/^/# /" $destdir/run_${dest}.sh
#sed -i "37s/^/# /" $destdir/run_${dest}.sh

#rm -f $destdir/*.c $destdir/*.prj $destdir/*.log $destdir/readme.txt
#rm -f $destdir/run_${dest}.sh

