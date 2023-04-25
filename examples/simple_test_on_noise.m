% A simple example how to run HDR-VDP to detect noise in a luminance
% gradient.

if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
end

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
%res = hdrvdp3( 'side-by-side', test, reference, 'luminance', ppd, { 'surround', 13 } );
res = hdrvdp3( 'detection', test, reference, 'luminance', ppd, { 'surround', 13, 'sensitivity_correction', 0.1, 'mtf', 'cie', 'age', 80, 'use_gpu', false } );

clf;

% Show the visualization of the differences. Note that the noise is more
% visible in the brighter part (bottom of the image). 
imshow( hdrvdp_visualize( 'pmap', res.P_map ) );

