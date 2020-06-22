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

img_lin = hdrvdp_gog_display_model( img_gamma, Y_peak, contrast, gamma, E_ambient );

tic;
img_sim = hdrvdp_simulate_vision( img_lin, 'native-rgb', ppd, {} );
toc


pfsview( img_sim );

%%
if 0
    
img_sim_gamma = (clamp(img_sim/Y_peak,0,1)).^(1/gamma);
img_lin_gamma = (img_lin/Y_peak).^(1/gamma);

imwrite( img_sim_gamma, 'testimg_filtered.png' );
imwrite( img_lin_gamma, 'testimg_non_filtered.png' );

end