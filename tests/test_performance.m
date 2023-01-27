% test metric performance - run a few times for a reliable measure

sz = [1080 1920]*2; % Image size

% The reference image is a luminance gradient from 0.1 to 1000 cd/m^2
reference = logspace( log10(0.1), log10(1000), sz(1) )' * ones( 1, sz(2) );

% The test image is the reference image with added relative (multiplicative)
% noise. 
noise_contrast = 0.1;
test = reference .* (1 + (rand( sz )-0.5)*2*noise_contrast);

% Find the angular resolution in pixels per visual degree:
% 24" HD monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [1920 1080]*2, 0.5 );

options = { 'use_gpu', false };
fprintf( 'Use GPU: %s\n', num2str(options{2}) );
tic
res = hdrvdp3( 'detection', test, reference, 'luminance', ppd, options );
toc

fprintf( 1, 'P_det = %g\nQ = %g\n', res.P_det, res.Q);
