t = 1;    

fit_global = [];

fitseq{t}.name = 'test SI modes';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.4062, 'si_sigma', -1, 'si_exp', 0, 'si_amp_exp', 0 };
%fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'do_si_gauss', false };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'si_mode', 'gauss_morph', 'do_si_gauss', false };
t = t+1;

calibrate_metric( @hdrvdp_test_wrapper, fitseq, fit_global );
