function sim_img = hdrvdp_simulate_vision( img, color_encoding, pixels_per_degree, options )
% For now img must be in the native linear RGB color space

assert( strcmp( color_encoding, 'native-rgb' ) );

if( ~exist( 'reconSpyr', 'file' ) )
    % If matlabPyrTools not in the path, add them now
    
    % Get the path to the hdrvdp directory
    [pathstr, name, ext] = fileparts(mfilename( 'fullpath' ));
    
    addpath( fullfile( pathstr, 'matlabPyrTools_1.4_fixed' ) );
    addpath( fullfile( pathstr, 'utils' ) );
    addpath( fullfile( pathstr, 'data' ) );
    
    % Re-check if everything went OK
    if( ~exist( 'reconSpyr', 'file' ) )
        error( 'Failed to add matlabPyrTools to the path.' );
    end
end


if ~exist( 'options', 'var' )
    options = {};
end

metric_par = hdrvdp_parse_options( 'simulate', options );
metric_par.pad_value = hdrvdp_determine_padding( img, metric_par );

img_ch = size(img,3);
img_sz = [size(img,1) size(img,2)];

if metric_par.use_gpu
    img = gpuArray( single(img) );
end

% ===== Step 1: the simulation of glare
if ~strcmp( metric_par.mtf, 'none' )
    
    mtf_filter = hdrvdp_get_from_cache( 'mtf_filter', [img_sz pixels_per_degree metric_par.age], @get_mtf_filter );
    
    if metric_par.use_gpu
        img_rgb_glare = zeros( size(img), 'gpuArray' );
        mtf_filter = gpuArray( single(mtf_filter) );
    else
        img_rgb_glare = zeros( size(img) );
    end
    
    % We want to apply glare only to values that are greated than the
    % display peak luminance
    img_pre_glare = img;
    in_disp_gamut = (img_pre_glare<metric_par.display_peak_Y);
    img_pre_glare(in_disp_gamut) = 0;
    
    for k=1:img_ch  % for each color channel
        % Use per-channel or one per all channels surround value
        if ischar( metric_par.pad_value )
            pad_value = metric_par.pad_value;
        else
            pad_value = metric_par.pad_value( k );
        end
        
        img_rgb_glare(:,:,k) =  clamp( fast_conv_fft( img_pre_glare(:,:,k), mtf_filter, pad_value ), 1e-5, 1e10 );
    end
    % We need to add back the values in the display gamut that we have
    % removed
    img_rgb_glare(in_disp_gamut) = img_rgb_glare(in_disp_gamut) + img(in_disp_gamut);
else
    % NO mtf
    img_rgb_glare = img;
end


% ===== Step 2: thresholding

img_lms = xyz2lms2006( rgb2xyz( img_rgb_glare ) ); % from rec709 to LMS - a quick hack for now

L_adapt = hdrvdp_local_adapt( img_lms(:,:,1) + img_lms(:,:,2), pixels_per_degree );

%img_Y = img_lms(:,:,1) + img_lms(:,:,2); % Luminance
%sigma_la = 0.5; % deg
%L_adapt = fast_gauss(max(img_Y,1e-6), sigma_la * pixels_per_degree );

illum_reduction = hdrvdp_senile_miosis( L_adapt, metric_par.age );

img_lms = img_lms .* repmat( illum_reduction, [1 1 3] );

img_dkl = lms2dkl_d65( img_lms );

mult_scale = hdrvdp_lpyr_dec();
mult_scale.do_gauss = true;
mult_scale.min_freq = 1; 

sccsf = SCCSF_ConeContrastMat();

% Note that the decomposition is done in the linear space without computing
% contrast. This could be bad choice of HDR images.
%sim_img_dkl = zeros(size(img_dkl), class(img));

LP = mult_scale.decompose( img_dkl, pixels_per_degree );

%LP = mult_scale.decompose( img_dkl(:,:,cc), pixels_per_degree );

band_freqs = LP.get_freqs();

%    base_band = LP.get_band(B_T.band_count(),1);

% For each band except the base band
for b = 1:(LP.band_count()-1)
    band_dkl = LP.get_band(b, 1);
    
    band_sz = [size(band_dkl,1) size(band_dkl,2)];
    lms_bkg = max( dkl2lms_d65( gausspyr_expand( LP.get_gauss_band(b+1,1), band_sz ) ), 1e-6 );
    lms_bkg_vec = reshape( lms_bkg, [numel(band_dkl)/3 3] );
    
    band_dkl_thr = zeros(size(band_dkl), class(band_dkl));
        
    rf_size_deg = 3*1.5/band_freqs(b); % receptive field size in deg
    area = pi*(rf_size_deg/2).^2;
    
    ds_factor = band_sz(1)/size(img,1); % downscaling factor
    sigma_int = rf_size_deg/2 * ds_factor * pixels_per_degree; % Sigma of spatial integration
    beta = 1;
    band_dkl_resp = (imgaussfilt( abs(band_dkl).^beta, sigma_int )).^(1/beta) * sigma_int*sqrt(2*pi);
    
%     if metric_par.do_rms_contrast
%         sigma = 2;
%         img_mu = imgaussfilt( band_dkl, sigma, 'padding', 'replicate' );
%         sigma_sq = max(0, imgaussfilt( band_dkl.^2, sigma, 'padding', 'replicate' ) - img_mu.^2);
%         cont_dkl = sqrt( sigma_sq );
%     else
%         cont_dkl = abs(band_dkl);
%     end
    
    for cc=1:3 % For each colour channel in the DKL space
                
        %        lms_bkg = max( imresize( img_lms, size(band), 'bicubic' ), 1e-6 );
        
        % Using SC-CSF from the CIE submission - perhaps we need to replace
        % with Maliha's model that is age-adaptive.
        %lambda = 5;
        %area = pi*(lambda / band_freqs(b)).^2;
        
        [~,LMS_delta_thr,~,~,LMS_delta] = sccsf.sensitivity_coldir( band_freqs(b), lms_bkg_vec, cc, area );
        
        % This should approximate the threshold for the color directions
        % used in the model.
        t = LMS_delta_thr(:,cc)/LMS_delta(:,cc) / (10^metric_par.sensitivity_correction * hdrvdp_aesl( band_freqs(b), metric_par ));
                
        band = band_dkl(:,:,cc);
        band_resp = band_dkl_resp(:,:,cc);        
        
        if 0
        % Hard threshold
        band_thr = band;
        band_thr(band_resp(:)<t) = 0;
        end
        
        if 1
        % Soft threshold
        t = reshape( t, size(band) );
        beta = 3.5;
        epsilon = 1e-5;
        P_det = 1 - exp( log(0.5)*(band_resp./(t+epsilon)).^beta );
        band_thr = P_det.*band;
        end        
        
        if isfield( metric_par, 'band_callback' )
            metric_par.band_callback( cc, b, band_freqs(b), band, band_thr, t, lms_bkg );
        end
        
        % Subtracting threshold does not work - colour changes
        %t = reshape( t, size(band) );
        %band_thr = sign(band).*max( 0, abs(band) - t );
        
        band_dkl_thr(:,:,cc) = band_thr;
                
    end
    LP = LP.set_band(b, 1, band_dkl_thr);
     
end

sim_img_dkl = LP.reconstruct() ./ repmat( illum_reduction, [1 1 3] );

sim_img = xyz2rgb( lms2006_2xyz( dkl2lms_d65( sim_img_dkl ) ) );

if metric_par.use_gpu
    sim_img = gather( sim_img );
end

    function mtf_filter = get_mtf_filter()
        rho2 = create_cycdeg_image( img_sz*2, pixels_per_degree ); % spatial frequency for each FFT coefficient, for 2x image size
        mtf_filter = hdrvdp_mtf( rho2, metric_par );
    end

end