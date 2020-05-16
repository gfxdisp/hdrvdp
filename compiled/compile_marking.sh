#!/bin/sh

destdir="./"
mkdir -p $destdir

dest='distrib_hdrvdp_marking'

host=`hostname`

#hdrvdp_dir=/export/users/mantiuk/projects/hdrvdp/hdrvdp-release
if [ "$host" = "Rafals-MacBook-Pro.local" ]; then
    hdrvdp_dir=/Users/rafal/Documents/MATLAB/hdrvdp
    MCC=/Applications/MATLAB_R2009b.app/bin/mcc
    toolbox_dir=/Users/rafal/Documents/MATLAB/toolboxes
else
    hdrvdp_dir=../
    MCC=/usr/groups/matlab/current/bin/mcc
    toolbox_dir=$HOME/projects/matlab_toolboxes
    metric_dir=../../analyze_marking_results/metrics
    pfstools_dir=$HOME/sw/share/pfstools/pfstools_matlab/
fi

#hdrvdp_dir=$HOME/projects/hdrvdp/hdrvdp-2.2.1/

# LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libstdc++.so.6

echo -n "Compiling ."
$MCC ${dest}.m \
    -m \
    -d $destdir \
    -v \
    -R -nodisplay \
    -I ${metric_dir} \
    -I ${metric_dir}/scielab_functions \
    -I ${toolbox_dir}/hdrim \
    -I ${toolbox_dir}/hvs \
    -I ${pfstools_dir} \
    -I ${toolbox_dir}/metric_batch_utils \
    -I ${hdrvdp_dir} \
    -I ${hdrvdp_dir}/utils \
    -I ${hdrvdp_dir}/data \
    -I ${hdrvdp_dir}/matlabPyrTools_1.4_fixed  \
    -a for_each_test.m \
    -a ${hdrvdp_dir}/data/emission_spectra_ccfl-lcd.csv \
    -a ${hdrvdp_dir}/data/emission_spectra_crt.csv \
    -a ${hdrvdp_dir}/data/emission_spectra_led-lcd-wcg.csv \
    -a ${hdrvdp_dir}/data/emission_spectra_led-lcd-srgb.csv \
    -a ${hdrvdp_dir}/data/emission_spectra_oled.csv \
    -a ${hdrvdp_dir}/data/d65.csv \
    -a ${hdrvdp_dir}/data/ciexyz31.csv \
    -a ${hdrvdp_dir}/data/log_cone_smith_pokorny_1975.csv \
    -a ${hdrvdp_dir}/data/cie_scotopic_lum.txt \
    -a sp0Filters \
    -a sp3Filters #> /dev/null

#sed -i "9s/^/# /" $destdir/run_${dest}.sh
#sed -i "14s/^/# /" $destdir/run_${dest}.sh
#sed -i "16s/^/# /" $destdir/run_${dest}.sh
#sed -i "37s/^/# /" $destdir/run_${dest}.sh

#rm -f $destdir/*.c $destdir/*.prj $destdir/*.log $destdir/readme.txt
#rm -f $destdir/run_${dest}.sh

