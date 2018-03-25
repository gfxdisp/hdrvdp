===============================================================
HDR-VDP-2.2 for video 
===============================================================

Copyright (C) Rafal K. Mantiuk

===============================================================
Prerequisites:
===============================================================

This version was compiled with the Matlab compiler and thus it
requires either installed Matlab or Matlab Runtime. The latter can be
downloaded and installed without a Matlab license from:

http://uk.mathworks.com/products/compiler/mcr/index.html

===============================================================
Usage (Linux/Unix):
===============================================================

To run HDR-VDP-2.2 on video sequences:

./run_hdrvdp_video.sh <MCR_PATH> <test_frames> <reference_frames> [--range from:step:to] [--mul N] [--ppd <pix-per-deg>] [--color-space <color_space>]

where:

<MCR_PATH> is the path either to Matlab root directory, or to the
Matlab Runtime directory.

<test_frames>, <reference_frames> - path to test (distorted) or
reference (original) frames containing the string %d, which will be
replaced with a frame number. Use %0Nd for N-leading zeros, as in C
printf function.

Only OpenEXR files are handled at the moment. Do NOT use Radiance .hdr
files as they do not offer sufficient precision to be used for quality
evaluation (to represent reference HDR frames).

Note that all the parameters MUST be specified AFTER the paths to test
and reference frames.

--range from:step:to, -r from:step:to, -r from:to

The frame numbers to use using Matlab-style range specification.

--mul <value>, -m <value>

Multiply input pixel values by the constant <value>. This option is
useful for absolute luminance scaling, see below.

--ppd <pix-per-deg>, -p <pix-per-deg>

Input frame spatial resolutions in pixel per one visual degree. This
parameter will depend on the screen spatial resolution (DPI) and the
viewing distance. Default value: 45

See also hdrvdp_pix_per_deg.m in Matlab version of HDR-VDP

--color-space <color-space>

Check hdrvdp.m in Matlab version of HDR-VDP for more info. Default:
rgb-bt.709


Examples:

Test the quality of the first 10 frames:

./run_hdrvdp_video.sh /usr/groups/matlab/current/ $HOME/tunnel_test/%05d.exr $HOME/tunnel_ref/%05d.exr -r 1:1:10


===============================================================
Important notes (read before using HDR-VDP for video)
===============================================================

* HDR-VDP requires input frames to be given in absolute photometric
  units. Most of the HDR video frames are represented in relative
  units (relative trichromatic RGB color values). This means that
  luminance computed from those values (Y = 0.2126 R + 0.7152 G +
  0.0722 B) is NOT absolute luminance in cd/m^2, but relative
  luminance. To transform images to absolute units, the RGB vales must
  be multiplied by an appropriate constant. Such constant will depend
  on an application and the brightness at which the scenes or images
  are going to be seen.

  If HDR-VDP-2 detects that the mean luminance value in an image is
  below 1 cd/m^2, it will report a warning message.

  Use -m option to scale input values into absolute units. For example, if
  the input frames are scaled so that value of 1 should be mapped to
  the highest brightness of a display, and the target HDR display has
  its peak luminance of 2000 cd/m^2, add a parameter -m 2000.

  See also: http://hdrvdp.sourceforge.net/wiki/index.php/Frequently_Asked_Questions
  
* This version of the HDR-VDP is very slow, especially at
  startup. This is specific to how Matlab compiler works - it just
  packs the files to be run without Matlab license, but it does
  nothing to remove the overhead of the entire Matlab Runtime
  environment.

  Ideally, HDR-VDP should be rewritten in C/C++ using OpenCL. 
  
===============================================================
More information
===============================================================

HDR-VDP project web page: http://hdrvdp.sourceforge.net/wiki/

HDR-VDP-2 paper:

HDR-VDP-2: A calibrated visual metric for visibility and quality predictions in all luminance conditions 
Rafał Mantiuk, Kil Joong Kim, Allan G. Rempel and Wolfgang Heidrich.
In: ACM Transactions on Graphics (Proc. of SIGGRAPH'11), 30(4), article no. 40, 2011

HDR-VDP-2.2 paper: 

HDR-VDP-2.2: A Calibrated Method for Objective Quality Prediction of High Dynamic Range and Standard Images.
Manish Narwaria, Rafal K. Mantiuk, Mattheiu Perreira Da Silva and Patrick Le Callet.
In Journal of Electronic Imaging, 24(1), 2015 (2015).

