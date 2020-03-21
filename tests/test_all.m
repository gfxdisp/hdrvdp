clear;
clear global;
t = 1;    

fit_global = [];


shared_opts =  { 'mask_p', 0.626364965266 ,  'mask_self', -0.639433427726 ,  'mask_xo', -0.0296070857664 ,  'mask_xn', 0.600231642778 ,  'mask_q', 0.560391743769 ,  'si_size', 0.412181318409, ...
    'do_aesl',false,'do_aod', false, 'do_cie_glare', false, 'do_slum', false, 'do_pu_dilate', false, 'masking_model', 'mul_norm', ...
    'do_spatial_pooling', false, 'do_si_gauss', true };

if( 0 )

fitseq{t}.name = 'test 1';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {}; 
fitseq{t}.extra_options = cat( 2, { 'peak_sensitivity',  2.13882959272 }, shared_opts );
t = t+1;


fitseq{t}.name = 'test 2';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {}; 
fitseq{t}.extra_options = cat( 2, { 'peak_sensitivity', 2.14999965916 }, shared_opts );
t = t+1;

fitseq{t}.name = 'test 3';
fitseq{t}.test_set = { 'csfflat' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {}; 
fitseq{t}.extra_options = cat( 2, { 'peak_sensitivity',  2.14999965916 }, shared_opts );
t = t+1;

end

fitseq{t}.name = 'test 4';
fitseq{t}.test_set = { 'ctimages' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {}; 
fitseq{t}.extra_options = cat( 2, { 'peak_sensitivity',  1.98414172786 }, shared_opts );
t = t+1;

calibrate_metric( @hdrvdp_test_wrapper, fitseq, fit_global );
