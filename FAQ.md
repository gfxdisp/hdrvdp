# Frequently Asked Questions

* Does HDR-VDP-3 work with any pair of HDR images?

  No. The images passed to the HDR-VDP-3 must be (approximately calibrated in absolute luminance units.

  Most of the HDR images in public databases are represented in relative units (relative trichromatic RGB color values). This means that luminance computed from those values ($Y = 0.2126 R + 0.7152 G + 0.0722 B$) is NOT absolute luminance in cd/m^2, but relative luminance. To transform images to absolute units, the RGB values must be multiplied by an appropriate constant. Such a constant will depend on an application and the brightness at which the scenes or images are going to be seen.

  If an HDR image is to be shown on an HDR display, it needs to be tone-mapped for that display. Such tone-mapping will mostly involve adjusting brightness and clipping some very bright and dark pixels, which cannot be shown on the display. 

  If you need a simple scaling, you can map the diffuse white colour in the image to about 200 cd/m^2, which is the peak luminance of a typical standard dynamic range display. To do so, find a surface in an image that is white and then multiply all RGB values by 200/L_surface where L_surface is the luminance of that surface (you can approximate with the value of the green channel if the surface is white).

  The HDR content stored using PQ OETF must be converted to the linear colour space before passing those images to HDR-VDP-3. Note that PQ gives absolute colorimetric values, which can be passed to HDR-VDP-3 without scaling.

* Why do HDR images need to be calibrated in absolute units before they can be used with HDR-VDP-3?

  Images shown on a bright display will reveal more distortions than images shown on a dark display. HDR-VDP-3 accounts for this effect and reduces the visibility for low absolute luminance values.

   If an image is uncalibrated and all values are less than 1 (which is not uncommon for some HDR images), HDR-VDP-3 will assume that the image is very dark (luminance below 1 cd/m^2) and is seen mostly using rod vision. Since rod vision is less sensitive than cone vision (in terms of contrast sensitivity), fewer distortions will be detected.

   You can check this paper for a more extensive discussion of why it is necessary to calibrate an image in absolute units (or simulate a display). [DOI](http://dx.doi.org/10.1109/ICIP.2016.7532488) [PDF](https://www.cl.cam.ac.uk/~rkm38/pdfs/mantiuk2016prac_hdr_metrics.pdf)

* Does HDR-VDP-3 report differences in colour?

   No. However, colour information is used to correctly compute photopic (daylight) and scotopic (night vision) luminance, i.e., Purkinje shift.

   You can use [ColorVideoVDP](https://github.com/gfxdisp/ColorVideoVDP) to measure the differences in colour. 

* Does HDR-VDP-3 work with ordinary (LDR/SDR) images?

  Yes. You need to specify `sRGB-display` as the `color_encoding` parameter and pass an RGB image in which the values in the range from 0 to 1. This colour encoding assumes that the peak luminance of the display is 100 cd/m^2. Note that the Matlab function `imread` will return a matrix of `uint8` or `unit16`, which needs to be converted to the normalized floating point matrix: `single(img)/2^8` or `single(img)/2^16`.

* How to interpret the quality predictor Q?

  HDR-VDP-3 reports image quality in the JOD (Just-Objectionable-Difference) units. The highest quality (no difference) is reported as 10, and lower values are reported for distorted content. In case of a very strong distortion or when comparing two unrelated images, the quality value can drop below 0.

  The main advantage of JODs is that they (a) should be linearly related to the perceived magnitude of the distortion, and (b) the difference of JODs can be interpreted as the preference prediction across the population. For example, if method A produces a video with the quality score of 8 JOD and method B gives the quality score of 9 JOD, it means that 75% of the population will choose method B over A. Refer to the plots on the [ColorVideoVDP web-page](https://github.com/gfxdisp/ColorVideoVDP?tab=readme-ov-file#predicted-quality-scores) for more information on how to interpret the differences in the JOD values. 

  Note that HDR-VDP-3 uses a different quality scale, which is not directly comparable to that of HDR-VDP-3. 

* Can HDR-VDP-3 be used to assess video quality?

  We found HDR-VDP-3 to be an effective video quality metric when Q predictors are computed per frame (or every n-th frame) and averaged. In fact, HDR-VDP-3 won [2023 HDR Video Quality Measurement Grand Challenge](https://t.co/SOiCGRaQuO?ref_src=twsrc%5Etfw%7Ctwcamp%5Eembeddedtimeline%7Ctwterm%5Escreen-name%3Ahdrsci%7Ctwcon%5Es1_c14). Because computation times are very long for video, we recommend running HDR-VDP-3 on a CUDA-capable macine. 

* How to interpret the visibility predictions: P_det and P_map ?

  `P_det` is the probability of detecting a difference for the entire image, assuming that each part of the image is equally attended. `P_map` is a map (2D matrix) of per-pixel probabilities. It should be interpreted as the probability of detection when an observer is focusing on a particular pixel.

  For the current version of the HDR-VDP-3, `P_det = max(P_map)`. It was found that this choice gives the best match to psychophysical data and is also the most conservative estimate. Intuitively, if a pattern starts to be noticeable, it is detected in the part of the image where it is the most visible (hence the maximum function) regardless whether that part takes 90% or 10% of a display. In fact, the probability of detection map already accounts for the higher visibility of larger areas (spatial integration).

  P_det is NOT the proportion of the population that will notice an artefact but rather a probability that an average observer will notice an artefact. This is an important distinction because the intra-observer variance (within an observer) is much smaller than inter-observer variance (within a population). As a result of that, the probability values (`P_det`) are reaching extreme values (0 and 1) much sooner than can be expected. For example, HDR-VDP-3 may be predicting a certain detection (P_det=1) while you can hardly see the artefact. This means that an average observer is more sensitive than your actual observer. In such a case, you should adjust the sensitivity parameter 'peak_sensitivity'.

  The probabilities `P_det` and `P_map` are NOT the probabilities of the two-alternative-forced-choice (2AFC) experiment, in which the probability is affected by the chance of guessing the right answer. The probability $P_{det}$ should be interpreted as the probability that an average observer correctly detects the difference while his or her chance of guessing is zero. For example an observer is presented a just noticeable pattern and a very large number (in fact, an infinite number) of flat luminance maps, from which he or she has to choose the one that contains the pattern. The $P_{det}$ can vary from 0 to 1, while the probability in the 2AFC experiment is normally within the range from 0.5 to 1 because an observer has at least 0.5 chance of guessing right. The following paragraphs explain in detail the difference between $P_{det}$ and the probabilities found in forced choice experiments.

  The probability of a positive answer in a forced choice experiment is equal to the probability of detection ($P_d$) plus the probability of a chance (correct guess) conditional on the case when the pattern is not detected:
    $P_p=P_d+(1-P_d){\cdot}P_c$.
  From the above equation, we get:
    $P_d=\frac{P_p-P_c}{1-P_c}$.
  In the two-alternative-choice experiment there is 50% chance of guessing the right answer ($P_c=0.5$). Therefore, in order to find the threshold for 50% probability of detection ($P_d=0.5$), the psychometric procedure is adjusted to converge at 75% probability of a positive answer ($P_p=0.75$). Thus, the probability of detection $P_d$, which is equivalent to $P_{det}$ in HDR-VDP-3, is different to the probability of giving a correct answer in an 2AFC experiment.

* Why are the HDR-VDP-3 visibility predictions so conservative?

  You may be surprised that the HDR-VDP 3 reports differences in the regions where you can barely see any difference. This is because the assumption is that the observer knows exactly where the distortion is located, which is not the case in typical situations. Also, even if the difference is visible, it may not be objectionable. For example, a small change in a complex texture may be hardly objectionable. In that case, the quality predictors $Q$ and $Q_{MOS}$ may be more suitable.

  Another reason for high sensitivity is that the HDR-VDP-3 was calibrated for the distortions that are localized within a Gaussian window of about 1-2 visual degree diameter. If the distortion spreads over larger areas, the visbility may be overpredicted. It is possible to reduce the sensitivity of the metric using the option `peak_sensitivity`, but the amount of the adjustment should be validated by performing some calibration experiment for a subset of the images you need to process.

  If the distortions are not localized, a better prediction can be obtained if the spatial pooling component of the metric is disabled. To disable it, pass { 'do_spatial_pooling', false, 'peak_sensitivity', 2.355708 } in the option list.The second argument adjusts the overall sensitivity to compensate for the lack of spatial integration and was found by fitting to the 'complex images' dataset. You may still want to further adjust this parameter for your particular application.

* How to improve HDR-VDP-3 predictions?

  HDR-VDP-3 does not model all possible factors that may affect the detection and discrimination performance. For example, the sensitivity can vary greatly if the task is to detect temporal difference when flicking between two images, as compared to the side-by-side presentation of a test and reference images. The default calibration values, which were determined in the side-by-side task, may not be optimal for other tasks.

  Most of these factors can be accounted for by adjusting the `peak_sensitivity` parameter. The best way to fine-tune the `peak_sensitivity` value is to run an experiment for one particular stimuli and determine the threshold. Then, adjust the "peak_sensitivity" parameter until HDR-VDP-3 predictions are consistent with the experimentally determined threshold. Once HDR-VDP-3 is calibrated this way, it should produce better predictions for the rest of the stimuli.

* Why does HDR-VDP-3 report visible differences in the part of the image with no differences?

  The HDR-VDP-3 analyzes a full range of spatial frequencies when predicting visibility. When the differences affect lower frequencies, the distortion cannot be precisely localized,  and the visible differences tend to "spill over" the boundary of the affected region. This is the current limitation of the HDR-VDP-3.

* Where to find more information on HDR-VDP-3?

  The [2023 arXiv paper](https://arxiv.org/abs/2304.13625) explains the differences between HDR-VDP-2 and HDR-VDP-3. For the detailed description of the model used in the metric, you need to refer to [2011 SIGGRAPH paper](http://dx.doi.org/10.1145/1964921.1964935).
