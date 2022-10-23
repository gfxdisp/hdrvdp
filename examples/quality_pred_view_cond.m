% This example demonstrates how HDR-VDP can be used to measure the
% degradation in image quality due to noise while accounting for the
% viewing conditions: viewing distance and display peak brightness.
%
% The plots show that image quality is less affected by noise when display 
% is seen from far or when the display is darker. This is because the noise
% is less visible and the observers has lower chance of noting the
% distortion. 
%
% Note, that it does NOT mean that the image absolute quality is better on
% a dark display or display that is seen from far. It means that the
% relative loss of quality due to the distortion is smaller on those displays. 
% See display_quality.m for an example how to predict the loss of display quality. 

if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
    addpath( fullfile( pwd, '../utils') );
end

% Display parameters
Y_peak = 200;     % Peak luminance in cd/m^2 (the same as nit)
contrast = 1000;  % Display contrast 1000:1
gamma = 2.2;      % Standard gamma-encoding
E_ambient = 100;  % Ambient light = 100 lux

% The input SDR images must have its peak value at 1.
% Note that this is a 16-bit image. Divide by 255 for 8-bit images.
I_ref = double(imread( 'wavy_facade.png' )) / (2^16-1);

% Make the image smaller for faster processing
I_ref = clamp(imresize(I_ref, 0.5, 'lanczos3' ),0,1);
sigma = 0.05;
noise = randn(size(I_ref,1),size(I_ref,2)) * sigma;
I_test_noise = clamp( I_ref + repmat( noise, [1 1 3] ), 0, 1 );

% Converting gamma-encoded images to absolute linear values (using a GOG
% display model).
% Note that we use I_ to denote gamma-encoded images and L_ to denote
% linear images.
L_ref = hdrvdp_gog_display_model( I_ref, Y_peak, contrast, gamma, E_ambient );
L_test_noise = hdrvdp_gog_display_model( I_test_noise, Y_peak, contrast, gamma, E_ambient );

% Viewing distances in meters
view_dists = [0.2 0.4 0.6 0.8 1.0 2];

Q_JOD = zeros( 1, length(view_dists) );
for kk=1:length(view_dists)
    fprintf( 'processing viewing distance of %g m ...\n', view_dists(kk) );
    
    % Find the angular resolution in pixels per visual degree:
    % 30" 4K monitor seen from a given distance
    ppd = hdrvdp_pix_per_deg( 30, [3840 2160], view_dists(kk) );
    
    res = hdrvdp3( 'quality', L_test_noise, L_ref, 'rgb-native', ppd );
    
    Q_JOD(kk) = res.Q_JOD;
end    

clf;
subplot( 1, 2, 1 );
plot( view_dists, Q_JOD, '-o' );
xlabel( 'Viewing distance [m]' );
ylabel( 'Quality [JOD]' );
ylim( [4 10] );
title( sprintf( 'Image with Gassian noise, \\sigma=%g', sigma ) );
drawnow;

%%
% Display peak brightness in cd/m^2 (or nit)
display_peak_Ys = [1 10 100 500 1000];

% Find the angular resolution in pixels per visual degree:
% 30" 4K monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 );

Q_JOD = zeros( 1, length(display_peak_Ys) );
for kk=1:length(display_peak_Ys)
    fprintf( 'processing peak luminance of %g cd/m^2 ...\n', display_peak_Ys(kk) );
        
    Y_peak = display_peak_Ys(kk);
    L_ref = hdrvdp_gog_display_model( I_ref, Y_peak, contrast, gamma, E_ambient );
    L_test_noise = hdrvdp_gog_display_model( I_test_noise, Y_peak, contrast, gamma, E_ambient );    
    
    res = hdrvdp3( 'quality', L_test_noise, L_ref, 'rgb-native', ppd, { 'disable_lowvals_warning', 'true' } );
    
    Q_JOD(kk) = res.Q_JOD;
end    

subplot( 1, 2, 2 );
plot( display_peak_Ys, Q_JOD, '-o' );
xlabel( 'Display peak luminance [cd/m^2]' );
ylabel( 'Quality [JOD]' );
set( gca, 'XScale', 'log' );
title( sprintf( 'Image with Gassian noise, \\sigma=%g', sigma ) );
