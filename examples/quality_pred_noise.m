% This example demonstrates how HDR-VDP can be used to measure the
% degradation in image quality due to noise. The quality is reported on
% the scale of JODs (Just Objectionable Differences), where 1 JOD means that 
% 75% of observers will choose one condition as better than the other given 
% two choice (50% detection rate when accounted for guesses). More details 
% on the psuchometric scaling and the JOD scale: 
% https://www.cl.cam.ac.uk/research/rainbow/projects/unified_quality_scale/
% 
% Identical images will have the JOD of 10 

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

% Find the angular resolution in pixels per visual degree:
% 30" 4K monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 );

% Noise
noise_levels = [0 0.01 0.03 0.06 0.1];
Q_JOD = zeros( 1, length(noise_levels) );
I_test_noise = cell( length(noise_levels), 1 );
for kk=1:length(noise_levels)
    fprintf( 'Processing noise level sigma=%g ...\n', noise_levels(kk) );
    % Create test image with added noise
    noise = randn(size(I_ref,1),size(I_ref,2)) * noise_levels(kk);
    I_test_noise{kk} = clamp( I_ref + repmat( noise, [1 1 3] ), 0, 1 );

    % Converting gamma-encoded images to absolute linear values (using a GOG
    % display model).
    % Note that we use I_ to denote gamma-encoded images and L_ to denote
    % linear images.
    L_ref = hdrvdp_gog_display_model( I_ref, Y_peak, contrast, gamma, E_ambient );
    L_test_noise = hdrvdp_gog_display_model( I_test_noise{kk}, Y_peak, contrast, gamma, E_ambient );

    res = hdrvdp3( 'quality', L_test_noise, L_ref, 'rgb-native', ppd );
    
    Q_JOD(kk) = res.Q_JOD;
end    


clf;
plot( noise_levels, Q_JOD, '-o' );
xlabel( 'Gaussian noise amplitude' );
ylabel( 'Quality [JOD]' );
ylim( [4 10] );

% Show the images with noise at the bottom of the plot
ax_pos = get( gca, 'pos' );
for kk=1:length(noise_levels)    
    marg = ax_pos(3)/length(noise_levels)*0.1;
    w = (ax_pos(3)-marg)/length(noise_levels);
    axes( 'pos', [marg+ax_pos(1)+(kk-1)*w 0 0.9*w 0.4] );
    imshow( I_test_noise{kk} );
    title( sprintf( '\\sigma=%g', noise_levels(kk) ) );
end

