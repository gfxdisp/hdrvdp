#!/bin/sh

destdir="./"
mkdir -p $destdir

dest='run_hdrvdp_test'

#hdrvdp_dir=/export/users/mantiuk/projects/hdrvdp/hdrvdp-release
hdrvdp_dir=/Users/rafal/Documents/MATLAB/hdrvdp

toolbox_dir=/Users/rafal/Documents/MATLAB/toolboxes

MCC=/Applications/MATLAB_R2009b.app/bin/mcc

echo -n "Compiling ."
#LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libstdc++.so.6 

$MCC ${dest}.m \
    -m \
    -d $destdir \
    -R -nodisplay \
    -I ${toolbox_dir}/hdrim \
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

rm -f $destdir/*.c $destdir/*.prj $destdir/*.log $destdir/readme.txt
#rm -f $destdir/run_${dest}.sh

