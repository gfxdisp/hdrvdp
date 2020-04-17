function metric_par = hdrvdp_parse_options( task, options )
% HDRVDP_PARSE_OPTIONS (internal) parse HDR-VDP options and create two
% structures: view_cond with viewing conditions and metric_par with metric
% parameters
%
% Copyright (c) 2010-2019, Rafal Mantiuk

% All rights reserved.
%
% Redistribution and use in source and binary forms, with or without
% modification, are permitted provided that the following conditions are met:
%  * Redistributions of source code must retain the above copyright notice,
%    this list of conditions and the following disclaimer.
%  * Redistributions in binary form must reproduce the above copyright notice,
%    this list of conditions and the following disclaimer in the  documentation
%    and/or other materials provided with the distribution.
%  * Neither the name of the HDR-VDP nor the names of its contributors may be
%    used to endorse or promote products derived from this software without
%    specific prior written permission.
%
% THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
% AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
% IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE
% ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER BE LIABLE FOR ANY
% DIRECT, INDIRECT, INCIDENTAL, SPECIAL,  EXEMPLARY, OR CONSEQUENTIAL DAMAGES
% (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES;
% LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND
% ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
% (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
% SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

% Defaults

metric_par.debug = false;

metric_par.base_dir = ''; % Used for calibration
metric_par.threshold_p = 0.75;
metric_par.p_obs = 0.8;

metric_par.ms_decomp = 'spyr';
metric_par.do_new_diff = false;
metric_par.do_sprob_sum = false;

metric_par.ignore_freqs_lower_than = [];

% Peak contrast from Daly's CSF for L_adapt = 30 cd/m^2
daly_peak_contrast_sens = 0.006894596;

%metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-2.355708;
metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-2.4;

metric_par.view_dist = 0.5;

metric_par.do_pixel_threshold = false;

metric_par.age = 24;

if 0 % With age related effects
    metric_par.do_asl = false; % Age related sensitivity loss - averaged [Sagawa 2001, JOSA, A, 18 (11), 2659-2667, 2001]
    metric_par.do_aslw = false; % Age related sensitivity loss - wavelength dependent (note, do not use both do_asl and do_aslw) [Sagawa 2001, JOSA, A, 18 (11), 2659-2667, 2001]
    metric_par.do_sl = false; % Senile miosis (smaller pupil at old age and low light) [Sloane 1988]
    metric_par.do_aesl = true; % Empirical (neural) sensitivity loss as a function of age
    metric_par.do_aod = true; % Aging optical density (Pokorny 1987).
    metric_par.do_mtf_aging = false;
    metric_par.do_slum = true; % light reduction due to senile miosis (Unified Formula based on
    % the Stanley and Davies function [Watson & Yellott 2012]
    metric_par.do_cie_glare = true; % Use age-adaptive CIE MTF to simulate glare
    
else % No aging-relted effects
    
    metric_par.do_asl = false; % Age related sensitivity loss - averaged [Sagawa 2001, JOSA, A, 18 (11), 2659-2667, 2001]
    metric_par.do_aslw = false; % Age related sensitivity loss - wavelength dependent (note, do not use both do_asl and do_aslw) [Sagawa 2001, JOSA, A, 18 (11), 2659-2667, 2001]
    metric_par.do_sl = false; % Senile miosis (smaller pupil at old age and low light) [Sloane 1988]
    metric_par.do_aesl = false; % Empirical (neural) sensitivity loss as a function of age
    metric_par.do_aod = false; % Aging optical density (Pokorny 1987).
    metric_par.do_mtf_aging = false;
    metric_par.do_slum = false; % light reduction due to senile miosis (Unified Formula based on
    
    metric_par.do_cie_glare = false;
    
end

%metric_par.aesl_slope_age = -3.85951; % not used anymore
metric_par.aesl_slope_freq = -2.711;
metric_par.aesl_base = -0.125539;
metric_par.do_pu_dilate = false;
metric_par.masking_norm = 0; % The L-p norm used for summing up energe from the band for masking
metric_par.masking_pool_size = 3; % The size of the kernel used for pooling masking signal energy

metric_par.spectral_emission = [];

metric_par.w_low = 0;
metric_par.w_med = 0;
metric_par.w_high = 0;

metric_par.orient_count = 4; % the number of orientations to consider

% Various optional features
metric_par.do_masking = true;
metric_par.do_mtf = true;
metric_par.noise_model = true;
metric_par.do_quality = false; % Do quality predictions
metric_par.do_quality_raw_data = false; % for development purposes only
metric_par.do_si_gauss = false;
metric_par.si_size = 1.008;
metric_par.si_mode='none';

metric_par.do_civdm = false; % contrast indepenent structural difference metric
metric_par.disable_lowvals_warning = false;

metric_par.steerpyr_filter = 'sp3Filters';

% Psychometric function
metric_par.psych_func_slope = log10(3.5);
%metric_par.beta = metric_par.psych_func_slope-metric_par.mask_p;


metric_par.si_size = -0.034244;

metric_par.pu_dilate = 3;

% Spatial summation
metric_par.si_slope = -0.850147;
metric_par.si_sigma = -0.000502005;
metric_par.si_ampl = 0;

% Cone and rod cvi functions
metric_par.cvi_sens_drop = 0.0704457;
metric_par.cvi_trans_slope = 0.0626528;
metric_par.cvi_low_slope = -0.00222585;

metric_par.rod_sensitivity = 0;
%metric_par.rod_sensitivity = -0.383324;
metric_par.cvi_sens_drop_rod = -0.58342;

% Achromatic CSF
metric_par.csf_m1_f_max = 0.425509;
metric_par.csf_m1_s_high = -0.227224;
metric_par.csf_m1_s_low = -0.227224;
metric_par.csf_m1_exp_low = log10( 2 );

metric_par.csf_sr_par = [1.1732 1.1478 1.2167 0.5547 2.9899 1.1414]; % rod sensitivity function

par = [0.061466549455263 0.99727370023777070]; % old parametrization of MTF
metric_par.mtf_params_a = [par(2)*0.426 par(2)*0.574 (1-par(2))*par(1) (1-par(2))*(1-par(1))];
metric_par.mtf_params_b = [0.028 0.37 37 360];

%metric_par.quality_band_freq = [15 7.5 3.75 1.875 0.9375 0.4688 0.2344];
metric_par.quality_band_freq = [60 30 15 7.5 3.75 1.875 0.9375 0.4688 0.2344 0.1172];

%metric_par.quality_band_w = [0.2963    0.2111    0.1737    0.0581   -0.0280    0.0586    0.2302];

% New quality calibration: LDR + HDR datasets - paper to be published
%metric_par.quality_band_w = [0.2832    0.2142    0.2690    0.0398    0.0003    0.0003    0.0002];
metric_par.quality_band_w = [0 0.2832 0.2832    0.2142    0.2690    0.0398    0.0003    0.0003    0 0];

metric_par.quality_logistic_q1 = 3.455;
metric_par.quality_logistic_q2 = 0.8886;

metric_par.calibration_date = '07 April 2020';

metric_par.surround = 'none';

metric_par.ms_decomp='spyr';
metric_par.steerpyr_filter='sp0Filters';

switch( task )
    case { 'side-by-side', 'sbs' }
        % Fitted to all datasets using the updated likelihood functions (06/01/2020)
        % This is a refit after changing spectrap processing pipeline
        % test_results/marking_2018_hdrvdp_all-4-stdout
        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-3.06985664248;
        metric_par.mask_self=1.26828328294;
        metric_par.mask_xn=-0.840107426263;
        metric_par.mask_xo=-5;
        metric_par.mask_p=0.527916941787;
        metric_par.do_sprob_sum=true;
        metric_par.mask_q=0.16864338698;
        metric_par.psych_func_slope=0.346080732562;
        metric_par.si_sigma=-0.465945860567;
        metric_par.do_robust_pdet = true;
        metric_par.do_spatial_total_pooling = false;
        
    case { 'quality' }
        % Fitted to all datasets using the updated likelihood functions (20/01/2018)
        % stdout_marking_2018_hdrvdp_all.11292728.out
        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-3.11025374333;
        metric_par.mask_self=1.24206881253;
        metric_par.mask_xn=-3.90220565414;
        metric_par.mask_xo=-5;
        metric_par.mask_p=0.50109838973;
        metric_par.do_sprob_sum=true;
        metric_par.mask_q=0.232268777883;
        metric_par.psych_func_slope=0.337677803715;
        metric_par.si_sigma=-0.495237472204;
        metric_par.do_robust_pdet = true;
        metric_par.do_spatial_total_pooling = false;
        
    case 'flicker'
        % Fitted to compression_flicker dataset  (06/01/2020)
        % This is a refit after changing spectrap processing pipeline
        % test_results/marking_flicker_peak_mask-1-stdout
        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-3.21285841778;
        metric_par.mask_self=1.09069351109;
        metric_par.mask_xn=-1.85831702383;
        metric_par.mask_xo=-5;
        metric_par.mask_p=0.487386230293;
        metric_par.do_sprob_sum=true;
        metric_par.mask_q=0.361826267199;
        metric_par.psych_func_slope=0.337677803715;
        metric_par.si_sigma=-0.495237472204;
        metric_par.do_robust_pdet = true;
        metric_par.do_spatial_total_pooling = false;
        
    case 'detection'
        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-2.3;
        
        % These are standard parameters that work well for Nachmias' data
        metric_par.mask_p=log10(2.2);
        metric_par.psych_func_slope=log10(3.5);
        
        % Fitted on "complexfest", "csfflat", "foley"
        % Calibration from 16/04/2020
        metric_par.mask_self = 1.26337;
        metric_par.mask_xo = 0.861961;
        metric_par.mask_xn = 0.648552;
        metric_par.mask_q = 0.253074;
        
        metric_par.do_sprob_sum=false;
        metric_par.do_robust_pdet = false;
        metric_par.do_spatial_total_pooling = true;
        metric_par.steerpyr_filter='sp3Filters';
        
    case 'civdm'
        % This is based on the side-by-side fit to the lpyr version of the
        % HDR-VDP
        %        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-3.02526881866;
        metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^-3.21285841778;
        metric_par.mask_self=-2.85377854165;
        metric_par.mask_xn=-5;
        metric_par.mask_xo=-5;
        metric_par.mask_p=0.502854303151;
        metric_par.do_sprob_sum=true;
        metric_par.mask_q=0.800895703035;
        metric_par.psych_func_slope=0.336473690955;
        metric_par.si_sigma=-1.02545330136 ;
        metric_par.do_robust_pdet = true;
        metric_par.do_spatial_total_pooling = false;
        metric_par.do_civdm = true;
        metric_par.ms_decomp='lpyr';
    otherwise
        error( 'Unknown task "%s"', task );
        
end

%metric_par.beta = metric_par.psych_func_slope-metric_par.mask_p;

metric_par.csf_sa1 = 30.162;
metric_par.csf_sa2 = 4.0627;
metric_par.csf_sa3 = 1.6596;
metric_par.csf_sa4 = 0.2712;

metric_par.csf_l02_p1 = 1.29776;
metric_par.csf_l02_p2 = 0.405782;
metric_par.csf_l02_p3 = 4.40602;
metric_par.csf_l02_p4 = 0.935314;
metric_par.csf_l02_p5 = 5.61425;

metric_par.csf_l20_p1 = 1.49222;
metric_par.csf_l20_p2 = 0.334278;
metric_par.csf_l20_p3 = 3.79542;
metric_par.csf_l20_p4 = 1.07327;
metric_par.csf_l20_p5 = 6.4635;

metric_par.csf_l150_p1 = 1.46213;
metric_par.csf_l150_p2 = 0.394533;
metric_par.csf_l150_p3 = 2.7755;
metric_par.csf_l150_p4 = 1.16577;
metric_par.csf_l150_p5 = 7.45665;

% process options
for i=1:2:length(options)
    
    switch options{i}
        case 'pixels_per_degree'
            metric_par.pix_per_deg = options{i+1};
        case 'viewing_distance'
            metric_par.view_dist = options{i+1};
        case 'peak_sensitivity'
            metric_par.sensitivity_correction = daly_peak_contrast_sens / 10.^(-options{i+1});
        otherwise
            % all other options
            %            if( ~isfield( metric_par, options{i} ) )
            %                error( 'hdrvdp: Unrecognized option "%s"', options{i} );
            %            end
            metric_par.(options{i}) = options{i+1};
    end
    
end


if( metric_par.do_cie_glare )
    
    % Fitted using CIE MTF function
    metric_par.csf_params = [ ...
        -1.05671   0.898161   5.45761   -0.0786382   0.599516
        -0.384375   0.795152   3.89881   0.0771853   1.61383
        0.00872078   0.905115   4.10715   0.376558   2.71432
        0.404192   0.829404   3.29249   0.513276   3.02625
        0.877578   0.754919   3.46239   0.686462   4.32562
        1.26376   0.590922   3.64907   0.900916   5.67248
        1.43405   0.50462   3.16537   1.00944   5.473
        1.48575   0.360659   3.3897   1.01405   4.00303 ];
    
    metric_par.csf_lums = [ 2e-05 0.0002 0.002 0.02 0.2 2 20 150];
    
    metric_par.csf_sa = [33.673 2.9277 0.59648 0.81346];
    
else
    
    if( 0 )
        % Fitted with the hdrvdp_mtf
        metric_par.csf_params = [ ...
            0.0160737   0.991265   3.74038   0.50722   4.46044
            0.383873   0.800889   3.54104   0.682505   4.94958
            0.929301   0.476505   4.37453   0.750315   5.28678
            1.29776   0.405782   4.40602   0.935314   5.61425
            1.49222   0.334278   3.79542   1.07327   6.4635
            1.46213   0.394533   2.7755   1.16577   7.45665 ];
        
        metric_par.csf_lums = [ 0.002 0.02 0.2 2 20 150];
        
        metric_par.csf_sa = [30.162 4.0627 1.6596 0.2712];
        
        
    else % Newly refitted
        
        metric_par.csf_params = [ ...
            -1.0616   1.15383   4.77915   -0.0041867   0.842891
            -0.384393   0.695289   3.73433   0.128209   2.05214
            0.00457513   0.877757   3.75012   0.444287   3.63706
            0.408742   0.857728   2.96337   0.629837   4.75694
            0.878861   0.704357   3.1894   0.768773   6.02335
            1.26445   0.537923   3.40246   0.986293   8.02949
            1.43506   0.445833   2.94113   1.10225   7.96202
            1.48458   0.243768   3.48255   1.05509   4.99245 ];
        
        metric_par.csf_lums = [ 2e-05 0.0002 0.002 0.02 0.2 2 20 150];
        
        metric_par.csf_sa = [33.736 2.8112 0.58833 0.82941];
        
    end
end

if( 0 ) % CSF tunning
    metric_par.csf_params = [ ...
        0.0160737   0.991265   3.74038   0.50722   4.46044
        0.383873   0.800889   3.54104   0.682505   4.94958
        0.929301   0.476505   4.37453   0.750315   5.28678
        metric_par.csf_l02_p1  metric_par.csf_l02_p2  metric_par.csf_l02_p3   metric_par.csf_l02_p4 metric_par.csf_l02_p5
        metric_par.csf_l20_p1  metric_par.csf_l20_p2  metric_par.csf_l20_p3   metric_par.csf_l20_p4 metric_par.csf_l20_p5
        metric_par.csf_l150_p1  metric_par.csf_l150_p2  metric_par.csf_l150_p3   metric_par.csf_l150_p4 metric_par.csf_l150_p5 ];
    
    metric_par.csf_sa = [metric_par.csf_sa1 metric_par.csf_sa2 metric_par.csf_sa3 metric_par.csf_sa4];
end

if isfield( metric_par, 'surround_l' )
    error( 'surround_l option is no longer supported. See "surround" option.' );
end

end
