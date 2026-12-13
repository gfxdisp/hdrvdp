# HDR-VDP-3: A calibrated visual metric for visibility and quality predictions in all luminance conditions

![HDR-VDP logo](data/HDR-VDPlogo_256.png)

This repository contains Matlab code of the HDR-VDP-3 - a visual
difference predictor for high dynamic range images. This is the
successor of the original HDR-VDP and HDR-VDP-2.

The previous version of the metric (version 2.2.2) can be found at http://hdrvdp.sourceforge.net/

The current version number and the list of changes can be found in the ChangeLog.txt.

# Changes 

Compared to version 2.2.2 of the metric, the current version contains the following major changes:

* HDR-VDP-3 now requires an additional parameter `task` which controls the type of image comparison: 
  * `side-by-side` - side-by-side comparison of two images
  * `flicker` - the comparison of two images shown in the same place and swapped every 0.5 second
  * `detection` - detection of a single difference in a multiple-alternative-forced-choice task (the same task as in HDR-VDP-2)
  * `quality` - prediction of image quality
  * `civdm` - contrast invariant visual difference metric that can compare LDR and HDR images
* civdm is a new experimental metric based on the ideas from [7]. See examples/compare_hdr_vs_tonemapped.m
* CSF function has been refitted to a newer data (from 2014)
* MTF can be disabled or switched to the CIE99 Glare Spread Function
* The metric now accounts for the age-related effects, as described in [2]
* The metric includes a model of local adaptation from [3]
* The tasks `side-by-side` and `flicker` have been calibrated on large datasets from [4] and [5].
* The task `quality` has been recalibrated using a new UPIQ dataset with other 4000 SDR and HDR images, all scaled in JOD units. 
* Added multiple examples in the `examples` folder
* The code has been re-organized and tested to run on a recent version of Matlab (2022a).
* The code runs in Octave.
* The code run on a GPU (in Matlab, if CUDA available).

# Installation

To install the metric just add the `hdrvdp` directory to the Matlab path. 

HDR-VDP requires matlabPyrTools (http://www.cns.nyu.edu/~lcv/software.html).
The first invocation of the hdrvdp3() function will add matlabPyrTools 
automatically to the Matlab path. If you already have matlabPyrTools in 
the path, the metric may fail, as HDR-VDP-3 requires a patched version of 
that toolbox. 

# Octave

Before you run the metric, import the packages:

```
pkg load statistics
pkg load image
```

See `examples/example_octave.m`.

# Using the metric

Running HDR-VDP-3 from Matlab:
```Matlab
% The reference image is a luminance gradient from 0.1 to 1000 cd/m^2
reference = logspace( log10(0.1), log10(1000), 512 )' * ones( 1, 512 );

% The test image is the reference image with added relative (multiplicative)
% noise. 
noise_contrast = 0.05;
test = reference .* (1 + (rand( 512, 512 )-0.5)*2*noise_contrast);

% Find the angular resolution in pixels per visual degree:
% 24" HD monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [1920 1200], 0.5 );

% Find the detection threshold for two images shown side by size. The
% images are shown on the background of 13 cd/m^2. Note that "test" and 
% "reference" images contain absolute luminance in cd/m^2 (nit). 
res = hdrvdp3( 'detection', test, reference, 'luminance', ppd, { 'surround', 13, 'sensitivity_correction', 0.1, 'mtf', 'cie', 'age', 80, 'use_gpu', false } );

clf;

% Show the visualization of the differences. Note that the noise is more
% visible in the brighter part (bottom of the image). 
imshow( hdrvdp_visualize( 'pmap', res.P_map ) );
```

For more examples, check the [examples](./examples/) folder and consult also the documentation for [hdrvdp3.m](./hdrvdp3.m) before running the metric. 

The metric accounts for many more factors than typical image quality metrics, such as PSNR or SSIM. Because of that, the metric requires fairly precise specification of viewing conditions: display resolution, viewing distance, display peak brightness. HDR images must be provided in the absolute photometric units (cd/m^2) to account for the screen brightness. If those paramaters are not set correctly, the predictions are likely to be inaccurate. See also [FAQ](./FAQ.md) section.

# References

Version 3 of the metric is described in the short paper:

HDR-VDP-3: A multi-metric for predicting image differences, quality and contrast distortions in high dynamic range and regular content
Rafal K. Mantiuk, Dounia Hammou, Param Hanji
[arXiv](https://arxiv.org/abs/2304.13625)


More detailed description can be found in the paper, which explains version 2 of the metric. 

[1] Mantiuk, R., Kim, K. J., Rempel, A. G., & Heidrich, W. (2011). 
HDR-VDP-2: A calibrated visual metric for visibility and quality predictions in all luminance conditions. 
ACM Transactions on Graphics, 30(4), 40:1-40:14. 
[DOI](https://doi.org/10.1145/2010324.1964935)

If you use the metric in your work/paper, please cite one of the above papers 
AND the version of the metric you used, for example "HDR-VDP 3.0.7". The best is to quote the full string, with the version number and the PPD, which HDR-VDP-3 reports when it is run. 

The current version includes the age-adaptive components described in:

[2] Mantiuk, R. K., & Ramponi, G. (2018). 
Age-dependent predictor of visibility in complex scenes. 
Journal of the Society for Information Display, 1–21. 
[DOI](https://doi.org/10.1002/jsid.623)

and a model of local adaptation from:

[3] Vangorp, P., Myszkowski, K., Graf, E. W., & Mantiuk, R. K. (2015). 
A model of local adaptation. 
ACM Transactions on Graphics, 34(6), 1–13. 
[DOI](https://doi.org/10.1145/2816795.2818086)


The tasks `side-by-side` and `flicker` have been calibrated on a large datasets from:

[4] Wolski, K., Giunchi, D., Ye, N., Didyk, P., Myszkowski, K., Mantiuk, R., … Mantiuk, R. K. (2018). 
Dataset and Metrics for Predicting Local Visible Differences. 
ACM Transactions on Graphics, 37(5), 1–14. 
[DOI](https://doi.org/10.1145/3196493)

and

[5] Ye, N., Wolski, K., & Mantiuk, R. K. (2019). 
Predicting Visible Image Differences Under Varying Display Brightness and Viewing Distance. 
2019 IEEE/CVF Conference on Computer Vision and Pattern Recognition (CVPR), 5429–5437. 
[DOI](https://doi.org/10.1109/CVPR.2019.00558)

The task `quality` has been calibrated on a new UPIQ dataset (publication in review), which has been scaled using the methods from: 

[6] Perez-Ortiz, M., Mikhailiuk, A., Zerman, E., Hulusic, V., Valenzise, G., & Mantiuk, R. K. (2019). 
From pairwise comparisons and rating to a unified quality scale. 
IEEE Transactions on Image Processing, 29, 1139-1151. 
[DOI](https://doi.org/10.1109/tip.2019.2936103)

The 'civdm' metric is experimental (paper in preparation) and based on the ideas from:

[7] Aydin, T. O., Mantiuk, R., Myszkowski, K., & Seidel, H.-P. (2008). 
Dynamic range independent image quality assessment. 
ACM Transactions on Graphics (Proc. of SIGGRAPH), 27(3), 69. 
[DOI](https://doi.org/10.1145/1360612.1360668)


# Calibration reports

The key feature of HDR-VDP is that it is calibrated and tested agains a large number of datasets. The peformance of the metric for the "detection" task can be checked at: https://gfxdisp.github.io/hdrvdp-reports/visibility_report/

# Datasets 

The datasets used to calibrate the `detection` task can be found [here](https://doi.org/10.17863/CAM.137647).

The `quality` task was calibrated on the [UPIQ dataset](https://doi.org/10.17863/CAM.68372), which is explained in [this paper](http://dx.doi.org/10.1109/TMM.2021.3076298).

# The family of VDP metrics

We have released a series of VDP metrics, each with different features and strengths:

| Metric | Predicts | Features | Prog. language |
|--------|----------|----------|----------------|
| [HDR-VDP](https://github.com/gfxdisp/hdrvdp) | Image quality, visibility, contrast distortions | Glare, aging | Matlab |
| [FovVideoVDP](https://github.com/gfxdisp/FovVideoVDP) | Image/Video quality | Foveated and non-foveated viewing | Matlab, Python (PyTorch) |
| [ColorVideoVDP](https://github.com/gfxdisp/ColorVideoVDP) | Image/Video quality, tone mapping quality | Colour (chromatic CSF) | Python (PyTorch), [C++/Halide](https://github.com/gfxdisp/ColorVideoVDP-halide), Matlab wrapper |

Each of the above metrics works on both standard- and high-dynamic-range content (SDR/HDR). ColorVideoVDP is the latest metric. It is also the fastest, especially the Halide version. HDR-VDP is the most feature-rich but it is also the slowest and not recommended for video. 

# Awards

HDR-VDP-3 won the 1st place in the [HDR Video Quality Measurement Grand Challenge](https://t.co/SOiCGRaQuO?ref_src=twsrc%5Etfw%7Ctwcamp%5Eembeddedtimeline%7Ctwterm%5Escreen-name%3Ahdrsci%7Ctwcon%5Es1_c14) (2023) in the full-reference category.

# Help and contact

Please refer to [FAQ](./FAQ.md) section first. Then use "Issues" tab in GitHub.

There is an old [google group](https://groups.google.com/group/hdrvdp) that contains some answers to the problems, but it is no longer active.
