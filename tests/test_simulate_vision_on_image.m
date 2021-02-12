if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
end

% Display parameters
Y_peak = 200;     % Peak luminance in cd/m^2 (the same as nit)
contrast = 1000;  % Display contrast 1000:1
gamma = 2.2;      % Standard gamma-encoding
E_ambient = 100;  % Ambient light = 100 lux



% Find the angular resolution in pixels per visual degree:
% 30" 4K monitor seen from 0.5 meters
ppd = 10; % hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 );

img_lin_full = hdrread( '../../vr_panoramas/chinese_garden_8k.hdr' );

%%
%img_lin = max( imresize( img_lin_full, 0.5 ), 1e-4 );
p = [2048+2024 2048];
img_lin = img_lin_full( p(2):(p(2)+1023), p(1):(p(1)+1023), : );

%ss_bright = repmat( any( img_lin>100, 3 ), [1 1 3] );
%img_lin(ss_bright) = img_lin(ss_bright)*100;

tic;
img_sim = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'mtf', 'none', 'age', 85, 'sensitivity_correction', 0 } );
%img_sim = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'mtf', 'cie', 'age', 25, 'display_peak_Y', Y_peak } );
%img_sim = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'mtf', 'cie', 'age', 80, 'display_peak_Y', Y_peak } );
%img_sim = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, { 'mtf', 'hdrvdp', 'display_peak_Y', Y_peak } );
toc


pfsview( cat( 2, img_lin, img_sim ) );

%%
%img_sim_gamma = (clamp(img_sim/Y_peak,0,1)).^(1/gamma);
%img_lin_gamma = (img_lin/Y_peak).^(1/gamma);

%imwrite( img_sim_gamma, 'testimg_filtered.png' );
%imwrite( img_lin_gamma, 'testimg_non_filtered.png' );
