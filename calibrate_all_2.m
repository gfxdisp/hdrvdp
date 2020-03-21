clear;
clear global;
t = 1;    

fit_global = [];

if( 0 )
fitseq{t}.name = 'otf fit';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'well' };
fitseq{t}.test_subset = { 'well' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.34722, 'otf_ijspeert_p1', 0.061466549455263, 'otf_ijspeert_p2', 0.99727370023777070 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', false, 'do_masking', false };
t = t + 1;

fitseq{t}.name = 'otf fit';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'well' };
fitseq{t}.test_subset = { 'well' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.34722, 'otf_ijspeert_p1', 0.061466549455263, 'otf_ijspeert_p2', 0.99727370023777070 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', false };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'otf fit';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'well' };
fitseq{t}.test_subset = { 'well' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, ...
    'peak_sensitivity', 3.931067, ...
    };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'steerpyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.29054 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', false, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'si_sigma', -0.570389, 'si_slope', -0.554455 ...
    };
end

if( 0 )
fitseq{t}.name = 'steerpyr';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.29054, 'mask_xo', -4.14329, 'mask_self', -2.94557 };
fitseq{t}.extra_options = { 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0 ...
    };

t = t + 1;
end

if( 0 )
fitseq{t}.name = 'steerpyr';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.46375 };
fitseq{t}.extra_options = { 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'mask_xo', -9.04825, 'mask_self', -3.94151 ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'steerpyr';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { 'gabor_h' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.45941 };
fitseq{t}.extra_options = { 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'mask_xo', -9.04825, 'mask_self', -3.94151 ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'steerpyr';
fitseq{t}.test_set = { 'color_glare' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.46375 };
fitseq{t}.extra_options = { 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'mask_xo', -9.04825, 'mask_self', -3.94151 ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'steerpyr csf';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { '20' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.29054 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'psych_func_slope', 0
    };

end

if( 0 )
fitseq{t}.name = 'steepyr masking extra xn mask';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -2.48806, 'mask_xn', -2.17857, ...
    'mask_q', 0.0807796, 'noise_model', false };
t = t+1;

fitseq{t}.name = 'steepyr masking extra xo mask';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -1.48806, 'mask_xn', -3.17857, ...
    'mask_q', 0.0807796, 'noise_model', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking band_norm';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -1.48806, 'mask_xn', -2.17857, ...
    'mask_q', 0.0807796, 'noise_model', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking test q_xo_xn';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.08448, 'mask_self', -2.18068, 'mask_xo', -2.03307, 'mask_xn', -2.48805, 'mask_q', -0.214718, 'mask_q_xo', 0.0622143, 'mask_q_xn', 0.0151132, 'noise_model', true };
t = t+1;

fitseq{t}.name = 'steepyr masking test q_xo_xn';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.14139, 'mask_self', -2.18068, 'mask_xo', -2.03307, 'mask_xn', -2.48805, 'mask_q', -0.214718, 'mask_q_xo', 0.0622143, 'mask_q_xn', 0.0151132, 'noise_model', true };
t = t+1;

fitseq{t}.name = 'steepyr masking test q_xo_xn';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.45023, 'mask_self', -2.18068, 'mask_xo', -2.03307, 'mask_xn', -2.48805, 'mask_q', -0.214718, 'mask_q_xo', 0.0622143, 'mask_q_xn', 0.0151132, 'noise_model', true };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'size theory';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { 'sz05' };
fitseq{t}.test_subset = { 'sz05' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.34175 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, ...
    'mask_self', -1.04999, 'mask_xo', -0.200817, 'mask_xn', -0.687602, 'mask_q', 0.00355277 };
t = t+1;

fitseq{t}.name = 'size theory';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { 'sz05' };
fitseq{t}.test_subset = { 'sz05' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.34175, ...
    'mask_self', -1.04999, 'mask_xo', -0.200817, 'mask_xn', -0.687602, 'mask_q', 0.00355277  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'cg problem';
fitseq{t}.test_set = { 'color_glare' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.4 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.0471, 'mask_self', 0.00319114, 'mask_xo', -0.133386, 'mask_q', log10(2.4) };
fitseq{t}.extra_options = { 'mask_p', log10(2) , 'mask_xn', -8 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.11334, 'mask_self', 0.00397345, 'mask_xo', -0.165111, 'mask_q', 0.41 };
fitseq{t}.extra_options = { 'mask_p', log10(3.5) , 'mask_xn', -8 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit c2';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2 2 ], ...
    'mask_self', 0.00397345, 'mask_xo', -0.165111, 'mask_q', 0.165302, 'mask_xn', -1 };
fitseq{t}.extra_options = { 'mask_p', log10(2) };
t = t+1;

fitseq{t}.name = 'mask fit c2';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2 2 ], ...
    'mask_self', 0.00397345, 'mask_xo', -0.165111, 'mask_q', 0.165302, 'mask_xn', -1 };
fitseq{t}.extra_options = { 'mask_p', log10(1) };
t = t+1;

fitseq{t}.name = 'mask fit c2';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2, ...
    'mask_self', 0.00397345, 'mask_xo', -0.165111, 'mask_q', 0.165302, 'mask_xn', -1 };
fitseq{t}.extra_options = { 'mask_p', log10(2) };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'foley p=2.4';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.11334, 'mask_self', 0.00397345, 'mask_xo', -0.165111, 'mask_q', log10(2) };
fitseq{t}.extra_options = { 'mask_p', log10(2.4) , 'mask_xn', -8 };
t = t+1;

fitseq{t}.name = 'shallow pf slope';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { 'mask_p', log10(2), 'psych_func_slope', log10(2) };
t = t+1;

fitseq{t}.name = 'shallow pf slope';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { 'mask_p', log10(2), 'psych_func_slope', log10(2) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'foley test';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.08197, 'mask_self', 0.189065, ...
    'mask_xo', 0.449199, 'mask_xn', 1.52512, 'mask_q', 0.49576, ...
    'mask_p',  0.544068 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'blackwell test';
fitseq{t}.test_set = { 'blackwell' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.5 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'shallow pf';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 0.1, 'si_sigma', 1.56277 };
fitseq{t}.extra_options = { 'mask_p', log10(2), 'psych_func_slope', log10(2) };
t = t+1;
end

if 0 
fitseq{t}.name = 'csf test lpyr';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208  }; %
fitseq{t}.extra_options = { 'mask_self', 0.174985050237 ,  'si_sigma', -1.00669599058 ,  'mask_p', -0.397158595141 ,  'mask_q', -0.480439791725 ,  'psych_func_slope', 0.463204328192, ...
    'mask_xn', -5, 'mask_xo', -5, 'do_masking', true, 'do_mtf', true, 'ms_decomp', 'lpyr', 'si_mode', 'none', 'do_sprob_sum', true  }; % 'aesl_slope_age', -1.0862,
t = t+1;
end


fitseq{t}.name = 'csf fit';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { }; 
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208, 'psych_func_slope', 0.31336, 'mask_p', 0.30214 }; %
fitseq{t}.extra_options = {  }; 
t = t+1;


calibrate_metric( @hdrvdp_test_wrapper, fitseq, fit_global );
