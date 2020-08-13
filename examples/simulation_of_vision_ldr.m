if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
end

% Display parameters
Y_peak = 200;     % Peak luminance in cd/m^2 (the same as nit)
contrast = 1000;  % Display contrast 1000:1
gamma = 2.2;      % Standard gamma-encoding
E_ambient = 100;  % Ambient light = 100 lux


% The input SDR images must have its peak value at 1.
% Note that this is a 16-bit image. Divide by 255 for 8-bit images.
img_gamma = double(imread( 'wavy_facade.png' )) / (2^16-1);

% Find the angular resolution in pixels per visual degree:
% 30" 4K monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 );

ppd_far = hdrvdp_pix_per_deg( 30, [3840 2160], 2.0 );

img_lin = hdrvdp_gog_display_model( img_gamma, Y_peak, contrast, gamma, E_ambient );

tic;
img_sim_young = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'age', 24 } );
img_sim_old = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'age', 80 } );
img_sim_dark = hdrvdp_simulate_vision( img_lin/200, 'native-rgb', ppd, { 'age', 24 } )*200;
img_sim_far = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd_far, { 'age', 24 } );
toc

%%

clf
subplot( 2, 2, 1 );
imshow( hdrvdp_gog_inv_display_model( img_sim_young, Y_peak, contrast, gamma, E_ambient ) );
title( 'As seen by young' );

subplot( 2, 2, 2 );
imshow( hdrvdp_gog_inv_display_model( img_sim_old, Y_peak, contrast, gamma, E_ambient ) );
title( 'As seen by old' );

subplot( 2, 2, 3 );
imshow( hdrvdp_gog_inv_display_model( img_sim_dark, Y_peak, contrast, gamma, E_ambient ) );
title( 'As seen on a very dark display' );

subplot( 2, 2, 4 );
imshow( hdrvdp_gog_inv_display_model( img_sim_far, Y_peak, contrast, gamma, E_ambient ) );
title( 'As seen from 2m' );

%%
if 0
    
img_sim_gamma = (clamp(img_sim/Y_peak,0,1)).^(1/gamma);
img_lin_gamma = (img_lin/Y_peak).^(1/gamma);

imwrite( img_sim_gamma, 'testimg_filtered.png' );
imwrite( img_lin_gamma, 'testimg_non_filtered.png' );

end