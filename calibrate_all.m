clear;
clear global;
t = 1;    

fit_global = [];

if( 0 )
fitseq{2}.name = 'Hex pattern cortex';
fitseq{2}.test_set = 'hex_patterns';
fitseq{2}.subset = 'hex';
fitseq{2}.fit_for = { 'peak_sensitivity', 'si_sigma', 'rod_sensitivity'};
fitseq{2}.start_val = [ 2.6444 -3.0749 1.33];
fitseq{2}.extra_options = { 'do_cortex', true };

fitseq{3}.name = 'Hex pattern hex';
fitseq{3}.test_set = 'hex_patterns';
fitseq{3}.subset = 'hex';
fitseq{3}.fit_for = { 'peak_sensitivity', 'si_sigma', 'selfmask_inhibition', 'mask_p', 'mask_q', 'rod_sensitivity' };
fitseq{3}.start_val = [ 3.0094 -0.9755 log10(0.5673) log10(0.4251) log10(0.2799) 0.79 ];
fitseq{3}.extra_options = { 'do_cortex', false };

fitseq{5}.name = 'Rovamo';
fitseq{5}.test_set = 'rovamo';
fitseq{5}.fit_for = { 'peak_sensitivity', 'si_sigma' };
fitseq{5}.start_val = [ 2.4 -0.9755 log10(0.5673) ];
fitseq{5}.extra_options = { 'do_cortex', true };


fitseq{6}.name = 'Whittle';
fitseq{6}.test_set = 'whittle_cont_discr';
fitseq{6}.fit_for = { 'peak_sensitivity', 'si_sigma', 'selfmask_inhibition', 'mask_p', 'mask_q' };
fitseq{6}.start_val = [ 3.0094 -0.9755 log10(0.5673) log10(0.4251) log10(0.2799)  ];
fitseq{6}.extra_options = { 'do_cortex', true };

end

if( 0 )
%fitseq{2}.name = 'cortex CSF tune';
%fitseq{2}.test_set = 'hex_patterns';
%fitseq{2}.subset = 'csf';
%fitseq{2}.fit_for = { 'peak_sensitivity', 'si_sigma', 'csf_epsilon', 'csf_lf_slope', 'csf_peak_shift' };
%fitseq{2}.start_val = [ 2.64406 -3.46955 -0.157079 -7.74264 -0.391061];
%fitseq{2}.extra_options = { 'do_cortex', true };

fitseq{3}.name = 'Foley with dip fixed p q';
fitseq{3}.test_set = 'foley';
fitseq{3}.fit_for = { 'selfmask_inhibition', 'xmask_inhibition', 'peak_sensitivity' };
fitseq{3}.start_val = [ 0.423868 2.17981 1.88227];
fitseq{3}.extra_options = { 'do_cortex', true, 'si_sigma', -0.717007, 'mask_p', log10(2.3144), 'mask_q', log10(2.3144-0.4) };

fitseq{5}.name = 'Rovamo';
fitseq{5}.test_set = 'rovamo';
fitseq{5}.fit_for = { 'peak_sensitivity', 'si_sigma', 'si_slope' };
fitseq{5}.start_val = [ 2.4 -0.9755 1];
fitseq{5}.extra_options = { 'do_cortex', true };

%fitseq{6}.name = 'Whittle';
%fitseq{6}.test_set = 'whittle_cont_discr';
%fitseq{6}.fit_for = { 'peak_sensitivity', 'si_sigma' };
%fitseq{6}.start_val = [ 3.0094 -0.9755 ];
%fitseq{6}.extra_options = { 'do_cortex', true };
end

if( 0 )

fitseq{7}.name = 'cortex CSF tune';
fitseq{7}.test_set = 'hex_patterns';
fitseq{7}.subset = 'csf';
fitseq{7}.fit_for = { 'peak_sensitivity', 'si_sigma', 'csf_epsilon', 'csf_lf_slope', 'csf_peak_shift' };
fitseq{7}.start_val = [ 2.64406 -3.46955 -0.157079 -7.74264 -0.391061];
fitseq{7}.extra_options = { 'do_cortex', true };
end

if( 0 )
fitseq{3}.name = 'Foley with dip fixed p q';
fitseq{3}.test_set = 'foley';
fitseq{3}.fit_for = { 'selfmask_inhibition', 'xmask_inhibition', 'peak_sensitivity' };
fitseq{3}.start_val = [ 0.423868 2.17981 1.88227];
fitseq{3}.extra_options = { 'do_cortex', true, 'si_sigma', -0.717007, 'mask_p', log10(2.3144), 'mask_q', log10(2.3144-0.4) };

fitseq{5}.name = 'Rovamo';
fitseq{5}.test_set = 'rovamo';
fitseq{5}.fit_for = { 'peak_sensitivity', 'si_sigma', 'si_slope' };
fitseq{5}.start_val = [ 2.4 -0.9755 1];
fitseq{5}.extra_options = { 'do_cortex', true };

end

if( 0 )

fitseq{1}.name = 'modelfest all';
fitseq{1}.test_set = 'modelfest';
fitseq{1}.fit_for = { 'peak_sensitivity', 'si_sigma', 'si_slope', 'csf_epsilon', 'csf_lf_slope', 'csf_peak_shift', 'selfmask_inhibition', 'xmask_inhibition', 'mask_p', 'mask_q', 'ibf_fix' };
fitseq{1}.start_val = [ 2.64406 -3.46955 2 -0.157079 -7.74264 -0.391061 0.423868 2.17981 0.36443 0.346188 0.3238];
fitseq{1}.extra_options = { 'do_cortex', true };


fitseq{2}.name = 'foley all mask';
fitseq{2}.test_set = 'foley';
fitseq{2}.fit_for = { 'peak_sensitivity', 'selfmask_inhibition', 'xmask_inhibition', 'mask_p', 'mask_q' };
fitseq{2}.start_val = [ 2.64406 0.423868 2.17981 0.36443 0.346188];
fitseq{2}.extra_options = { 'do_cortex', true };

fitseq{3}.name = 'Foley with dip fixed p q';
fitseq{3}.test_set = 'foley';
fitseq{3}.fit_for = { 'selfmask_inhibition', 'xmask_inhibition', 'peak_sensitivity' };
fitseq{3}.start_val = [ 0.423868 2.17981 1.88227];
fitseq{3}.extra_options = { 'do_cortex', true, 'si_sigma', -0.717007, 'mask_p', log10(2.3144), 'mask_q', log10(2.3144-0.4) };

fitseq{5}.name = 'Rovamo';
fitseq{5}.test_set = 'rovamo';
fitseq{5}.fit_for = { 'peak_sensitivity', 'si_sigma', 'si_slope' };
fitseq{5}.start_val = [ 2.4 -0.9755 1];
fitseq{5}.extra_options = { 'do_cortex', true };

fitseq{6}.name = 'Rovamo csf tune';
fitseq{6}.test_set = 'rovamo';
fitseq{6}.fit_for = { 'peak_sensitivity', 'si_sigma', 'si_slope', 'csf_epsilon', 'csf_lf_slope', 'csf_peak_shift' };
fitseq{6}.start_val = [ 2.6 2.37 1 -0.157079 -7.74264 -0.391061];
fitseq{6}.extra_options = { 'do_cortex', true };

end

if( 0 )
fitseq{1}.name = 'modelfest oldmask';
fitseq{1}.test_set = 'modelfest';
fitseq{1}.fit_for = { 'peak_sensitivity', 'csf_epsilon', 'si_sigma', 'csf_lf_slope', 'csf_peak_shift', 'ibf_fix' };
fitseq{1}.start_val = [ 2.53978 0.0296958 -0.703657 -7.74264 -0.391061 0.321901];
fitseq{1}.extra_options = { 'do_cortex', true, 'si_slope', 2, 'selfmask_inhibition', 0.423868, ...
  'xmask_inhibition', 2.17981, 'mask_p', 0.36443, 'mask_q', 0.346188 };
end

if( 0 )
fitseq{2}.name = 'foley oldmask';
fitseq{2}.test_set = 'foley';
fitseq{2}.fit_for = { 'peak_sensitivity', 'selfmask_inhibition', 'xmask_inhibition', 'mask_p', 'mask_q' };
fitseq{2}.start_val = [ 2.64406 0.423868 2.17981 0.36443 0.346188];
fitseq{2}.extra_options = { 'do_cortex', true, 'csf_epsilon', 0.00958857, 'si_sigma', -0.70363, 'csf_lf_slope', -10.7085, 'csf_peak_shift', -0.553131, 'ibf_fix', 0.321678 };

end

if( 0 )
fitseq{2}.name = 'modelfest and foley';
fitseq{2}.test_set = { 'modelfest', 'foley' };
fitseq{2}.fit_params = { '*peak_sensitivity', [2.58 1.82], 'selfmask_inhibition', -0.236572, 'xmask_inhibition', 5.57392, 'mask_p', 0.784309, 'mask_q', 0.647938 };
fitseq{2}.extra_options = { 'do_cortex', true  };
end


if( 0 )
fitseq{2}.name = 'psych_slope_inv_det';
fitseq{2}.test_set = { 'foley' };
fitseq{2}.fit_params = { 'selfmask_inhibition', -0.236572, 'xmask_inhibition', 5.57392, 'mask_p', 0.0672, 'mask_q', 0.647938, 'psych_s', 0.3 };
fitseq{2}.extra_options = { 'do_cortex', true, 'peak_sensitivity', 1.842750  };
end

if( 0 )
fitseq{2}.name = 'psych_slope';
fitseq{2}.test_set = { 'modelfest', 'foley' };
fitseq{2}.subset = { [], 'no45' };
fitseq{2}.fit_params = { '*peak_sensitivity', [2.5765 1.7394], 'selfmask_inhibition', -0.054213, 'xmask_inhibition', 1.0466, 'mask_p', -0.0014524, 'mask_q', 0.63777, 'psych_s', 0.37652, 'ibf_fix', 0.321678 };

fitseq{2}.extra_options = { 'do_cortex', true  };
end


if( 0 )
fitseq{2}.name = 'complexfest mf fit';
fitseq{2}.test_set = { 'complexfest4' };
fitseq{2}.fit_params = { 'peak_sensitivity', [1.7394] };
fitseq{2}.extra_options = { 'do_cortex', true  };

fitseq{3}.name = 'rovamo mf fit';
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.fit_params = { 'peak_sensitivity', [1.7394] };
fitseq{3}.extra_options = { 'do_cortex', true  };
end

if( 0 )
fitseq{4}.name = 'blackwell mf fit adapt_csf';
fitseq{4}.test_set = { 'blackwell' };
fitseq{4}.fit_params = { 'peak_sensitivity', [1.7394] };
fitseq{4}.extra_options = { 'do_cortex', true  };
end

if( 0 )
fitseq{3}.name = 'per band si';
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.fit_params = { 'peak_sensitivity', [2.65802], 'si_slope', 2, 'si_sigma', -0.70363 };
fitseq{3}.extra_options = { 'do_cortex', true  };
end

if( 0 )
fitseq{3}.name = 'rovamo mf diff mask si';
fitseq{3}.test_set = { 'rovamo', 'modelfest' };
fitseq{3}.fit_params = { '*peak_sensitivity', [2.9044 2.5], 'si_slope', 1.9616, 'si_sigma', 0.0173608 };
fitseq{3}.extra_options = { 'do_cortex', true  };

end

if( 0 )
    
fitseq{3}.name = 'rovamo mf csf tune';
fitseq{3}.test_set = { 'rovamo', 'modelfest' };
fitseq{3}.fit_params = { '*peak_sensitivity', [2.75116 2.59926], 'si_slope', 1.51439, 'si_sigma', 0.0280728, 'csf_epsilon', 0.00958857, 'csf_lf_slope', -10.7085, 'csf_peak_shift', -0.553131 };
fitseq{3}.extra_options = { 'do_cortex', true  };

end

if( 0 )
fitseq{2}.name = 'rovamo freqrel';
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.fit_params = { 'peak_sensitivity', [2.81057], 'si_slope', 1.62878, 'si_sigma', 0.054186, 'si_freqrel', 1.1, 'csf_lf_slope', -3.28804};
fitseq{2}.extra_options = { 'do_cortex', true, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };

fitseq{1}.name = 'foley new si';
fitseq{1}.test_set = { 'foley' };
fitseq{1}.subset = { 'no45' };
fitseq{1}.fit_params = { 'peak_sensitivity', 1.8 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_slope', 1.62878, 'si_sigma', 0.054186, 'csf_epsilon', 0.00573027, 'csf_lf_slope', -3.28804, 'csf_peak_shift', -0.510958 };
end

if( 0 )

fitseq{1}.name = 'rovamo per freq very low';
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.subset = { 'very_low' };
fitseq{1}.fit_params = { 'peak_sensitivity', [2.86141], 'si_slope', 2.05266, 'si_sigma', 0.0823401 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'csf_lf_slope', -1.32811, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };

fitseq{2}.name = 'rovamo per freq low';
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.subset = { 'low' };
fitseq{2}.fit_params = { 'peak_sensitivity', [2.86141], 'si_slope', 2.05266, 'si_sigma', 0.0823401 };
fitseq{2}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'csf_lf_slope', -1.32811, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };

fitseq{3}.name = 'rovamo per freq med';
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.subset = { 'med' };
fitseq{3}.fit_params = { 'peak_sensitivity', [2.86141], 'si_slope', 2.05266, 'si_sigma', 0.0823401 };
fitseq{3}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'csf_lf_slope', -1.32811, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };

fitseq{4}.name = 'rovamo per freq high';
fitseq{4}.test_set = { 'rovamo' };
fitseq{4}.subset = { 'high' };
fitseq{4}.fit_params = { 'peak_sensitivity', [2.86141], 'si_slope', 2.05266, 'si_sigma', 0.0823401 };
fitseq{4}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'csf_lf_slope', -1.32811, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };


fitseq{5}.name = 'rovamo freq_slope_sigma';
fitseq{5}.test_set = { 'rovamo' };
fitseq{5}.fit_params = { 'peak_sensitivity', 2.81458, 'si_slope', 2.05233, 'si_sigma', 0.0944939, 'si_freq_sigma', 0.396652, 'si_freq_slope', 0.138237, 'csf_lf_slope', -8.35969, 'csf_epsilon', 0.00973446, 'csf_peak_shift', -0.450841 };   
fitseq{5}.extra_options = { 'do_cortex', true };

end


if( 0 )
fitseq{1}.name = 'rovamo per freq very low mf';
fitseq{1}.test_set = { 'rovamo', 'modelfest' };
fitseq{1}.subset = { 'very_low', 'gabor' };
fitseq{1}.fit_params = { '*peak_sensitivity', [2.94691 2.5], 'si_slope', 1.84537, 'si_sigma', 0.0863349, 'csf_lf_slope', -1.32811, 'csf_epsilon', 0.00573027, 'csf_peak_shift', -0.510958 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0 };
end

if( 0 )
fitseq{1}.name = 'rovamo per spec freq';
fitseq{1}.test_set = { 'rovamo', 'rovamo', 'rovamo', 'rovamo' };
fitseq{1}.subset = { 'f025', 'f100', 'f800', 'f3200' };
fitseq{1}.fit_params = { '*peak_sensitivity', [2.94691 2.94691 2.94691 2.94691], 'si_slope', 1.8, '*si_sigma', [0.0863349 0.0863349 0.0863349 0.0863349] };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0 };
end

if( 0 )
fitseq{1}.name = 'rovamo 025 100';
fitseq{1}.test_set = { 'rovamo', 'rovamo' };
fitseq{1}.subset = { 'f025', 'f100' };
fitseq{1}.fit_params = { '*peak_sensitivity', [2.05513 2.03747], 'si_sigma', -1.03469 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'si_slope', 0.293342 };
end

if( 0 )
fitseq{1}.name = 'rovamo per spec freq';
fitseq{1}.test_set = { 'rovamo', 'rovamo', 'rovamo', 'rovamo' };
fitseq{1}.subset = { 'f025', 'f100', 'f800', 'f3200' };
fitseq{1}.fit_params = { '*peak_sensitivity', [1.97145 2.31152 2.36516 1.28563], '*si_sigma', [-1.05996 -1.02755 -1.10745 -1.09525] };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'si_slope', 2, };
end

if( 0 )
fitseq{1}.name = 'rovamo 025';
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.subset = { 'f025' };
fitseq{1}.fit_params = { 'peak_sensitivity', 1.74571, 'si_sigma', 0.384516 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'si_slope', 2, };


fitseq{2}.name = 'rovamo 100';
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.subset = { 'f100' };
fitseq{2}.fit_params = { 'peak_sensitivity', 1.74571, 'si_sigma', 0.384516 };
fitseq{2}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0 };


fitseq{3}.name = 'rovamo 800';
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.subset = { 'f800' };
fitseq{3}.fit_params = { 'peak_sensitivity', 1.74571, 'si_sigma', 0.384516 };
fitseq{3}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'si_slope', 2, };

fitseq{4}.name = 'rovamo 3200';
fitseq{4}.test_set = { 'rovamo' };
fitseq{4}.subset = { 'f3200' };
fitseq{4}.fit_params = { 'peak_sensitivity', 1.74571, 'si_sigma', 0.384516 };
fitseq{4}.extra_options = { 'do_cortex', true, 'si_freq_sigma', 1, 'si_freq_slope', 0, 'si_slope', 2, };

end

if( 0 )
fitseq{1}.name = 'rovamo unified';
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.fit_params = { 'peak_sensitivity', [1.5], 'si_sigma', 0.99, 'si_freq_s', -0.8, 'si_freq_sigma', -0.7  };
fitseq{1}.extra_options = { 'do_cortex', true };

end

if( 0 )
fitseq{1}.name = 'rovamo fit';
fitseq{1}.test_set = { 'modelfest' };
fitseq{1}.fit_params = { 'peak_sensitivity', [1.5] };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_sigma', 1.02855, 'si_freq_s', 0.369577, 'si_freq_sigma', -0.726875 };

fitseq{2}.name = 'rovamo and modelfest';
fitseq{2}.test_set = { 'modelfest', 'rovamo' };
fitseq{2}.fit_params = { '*peak_sensitivity', [1.5 1.36], 'si_sigma', 1.02855, 'si_freq_s', 0.369577, 'si_freq_sigma', -0.726875, 'csf_lf_slope', -1.32811 };
fitseq{2}.extra_options = { 'do_cortex', true };
end

if( 0 )
fitseq{1}.name = 'rovamo model 2';
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.fit_params = { 'peak_sensitivity', 1.36009, 'si_sigma', 1.02855, 'si_freq_s', 0.369577, 'si_freq_sigma', -0.726875 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_model', 2 };

fitseq{2}.name = 'rovamo model 3';
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.fit_params = { 'peak_sensitivity', 1.36009, 'si_sigma', 1.02855, 'si_freq_s', 0.369577, 'si_freq_sigma', -0.726875 }; 
fitseq{2}.extra_options = { 'do_cortex', true, 'si_model', 3 };

fitseq{3}.name = 'rovamo model 1 CSF fit';
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.fit_params = { 'peak_sensitivity', 1.36009, 'csf_lf_slope', -8.35969, 'csf_epsilon', 0.00973446, 'csf_peak_shift', -0.450841 };
fitseq{3}.extra_options = { 'do_cortex', true, 'si_model', 1, 'si_sigma', 1.02855, 'si_freq_s', 0.369577, 'si_freq_sigma', -0.726875 };
end

if( 0 )
fitseq{2}.name = 'hex model 3';
fitseq{2}.test_set = { 'hex_patterns' };
fitseq{2}.subset = { 'hex' };
fitseq{2}.fit_params = { 'peak_sensitivity', 2.36009, 'si_sigma', 2.67584, 'si_freq_s', 0.756982, 'si_freq_sigma', 0.482147, 'csf_lf_slope', -8.35969, 'csf_epsilon', 0.00973446, 'csf_peak_shift', -0.450841 }; 
fitseq{2}.extra_options = { 'do_cortex', true, 'si_model', 3 };

fitseq{3}.name = 'hex model 2';
fitseq{3}.test_set = { 'hex_patterns' };
fitseq{3}.subset = { 'hex' };
fitseq{3}.fit_params = { 'peak_sensitivity', 2.36009, 'si_sigma', 2.44944, 'si_freq_s', 0.2784, 'si_freq_sigma', -0.360879, 'csf_lf_slope', -8.35969, 'csf_epsilon', 0.00973446, 'csf_peak_shift', -0.450841 }; 
fitseq{3}.extra_options = { 'do_cortex', true, 'si_model', 2 };
end

if( 0 )
fitseq{1}.name = 'ssi 025';
fitseq{1}.subset = { 'f025' };
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', log10(sqrt(269/pi)), 'si_trans', log10(2), 'si_slope', log10(0.25) };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_model', 2 };

fitseq{2}.name = 'ssi 100';
fitseq{2}.subset = { 'f100' };
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', log10(sqrt(269/pi)), 'si_trans', log10(2), 'si_slope', log10(0.25) };
fitseq{2}.extra_options = { 'do_cortex', true, 'si_model', 2 };

fitseq{3}.name = 'ssi 800';
fitseq{3}.subset = { 'f800' };
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', log10(sqrt(269/pi)), 'si_trans', log10(2), 'si_slope', log10(0.25) };
fitseq{3}.extra_options = { 'do_cortex', true, 'si_model', 2 };


fitseq{4}.name = 'ssi 3200';
fitseq{4}.subset = { 'f3200' };
fitseq{4}.test_set = { 'rovamo' };
fitseq{4}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', log10(sqrt(269/pi)), 'si_trans', log10(2), 'si_slope', log10(0.25) };
fitseq{4}.extra_options = { 'do_cortex', true, 'si_model', 2 };
end

if( 0 )

fitseq{1}.name = 'ssi 025';
fitseq{1}.subset = { 'f025' };
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', 1.414, 'si_a', 0 };
fitseq{1}.extra_options = { 'do_cortex', true, 'si_model', 3 };


fitseq{2}.name = 'ssi 100';
fitseq{2}.subset = { 'f100' };
fitseq{2}.test_set = { 'rovamo' };
fitseq{2}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', 1.41466, 'si_a', 0 };
fitseq{2}.extra_options = { 'do_cortex', true, 'si_model', 3 };

fitseq{3}.name = 'ssi 800';
fitseq{3}.subset = { 'f800' };
fitseq{3}.test_set = { 'rovamo' };
fitseq{3}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', 1.41466, 'si_a', 0 };
fitseq{3}.extra_options = { 'do_cortex', true, 'si_model', 3 };


fitseq{4}.name = 'ssi 3200';
fitseq{4}.subset = { 'f3200' };
fitseq{4}.test_set = { 'rovamo' };
fitseq{4}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', 1.41466, 'si_a', 0 };
fitseq{4}.extra_options = { 'do_cortex', true, 'si_model', 3 };


fitseq{5}.name = 'ssi all';
fitseq{5}.test_set = { 'rovamo' };
fitseq{5}.fit_params = { 'peak_sensitivity', 2.2009, 'si_rc0', 1.41466, 'si_a', 0 };
fitseq{5}.extra_options = { 'do_cortex', true, 'si_model', 3 };
end

if( 0 )
fitseq{1}.name = 'ssi 025';
fitseq{1}.subset = { 'f025' };
fitseq{1}.test_set = { 'rovamo' };
fitseq{1}.fit_params = { 'peak_sensitivity', 1.9, 'si_slope', -0.95, 'si_trans', log10(4) }; %, 'si_trans', log10(2)
fitseq{1}.extra_options = { 'do_cortex', true, 'si_model', 2 };
end


if( 0 )
fitseq{t}.name = 'modelfest';
fitseq{t}.test_set = 'modelfest';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6  };
fitseq{t}.extra_options = { };
t = t + 1;

fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6 };
fitseq{t}.extra_options = { };
t = t + 1;

fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6, 'mask_q',  0.21349 };
fitseq{t}.extra_options = {  };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6+rand()-0.5, 'mask_q',  0.21349+rand()-0.5, 'mask_self', -0.086026+rand()-0.5, ...
    'mask_xo', -0.479899+rand()-0.5, 'mask_xc', -0.426324+rand()-0.5 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6+rand()-0.5, 'mask_q',  0.21349+rand()-0.5, 'mask_self', -0.086026+rand()-0.5, ...
    'mask_xo', -0.479899+rand()-0.5, 'mask_xc', -0.426324+rand()-0.5 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6+rand()-0.5, 'mask_q',  0.21349+rand()-0.5, 'mask_self', -0.086026+rand()-0.5, ...
    'mask_xo', -0.479899+rand()-0.5, 'mask_xc', -0.426324+rand()-0.5 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6+rand()-0.5, 'mask_q',  0.21349+rand()-0.5, 'mask_self', -0.086026+rand()-0.5, ...
    'mask_xo', -0.479899+rand()-0.5, 'mask_xc', -0.426324+rand()-0.5 };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'complex masking peak';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_self', -1, 'mask_q', 0.21349 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'mask_xo', -4, 'mask_xc', -4, 'peak_sensitivity', 2.46484 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = '4AFC results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2.4 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'mask_xc', -4, 'mask_xo', -4, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2, 'mask_xo', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'mask_xc', -4, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2, 'mask_xo', 0, 'mask_xc', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2, 'mask_xo', 0, 'mask_xc', 0, 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t + 1;

fitseq{t}.name = '4AFC results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2, 'mask_xo', 0, 'mask_xc', 0, 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'modelfest peak';
fitseq{t}.test_set = 'modelfest';
fitseq{t}.subset = 'gabor';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.5 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'mask_self', -4, 'mask_xo', -4, 'mask_xc', -4 };
t = t + 1;
end

if( 0 )
    fitseq{t}.name = 'complex masking';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.subset = 'noise';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6+rand()-0.5, 'mask_q',  0.21349+rand()-0.5, 'mask_self', -0.086026+rand()-0.5, ...
    'mask_xo', -0.479899+rand()-0.5, 'mask_xc', -0.426324+rand()-0.5 };
fitseq{t}.extra_options = {  };
t = t + 1;

end


if( 0 )
fitseq{t}.name = 'test fit all';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'mask_xo', -4, 'mask_xc', -4, 'peak_sensitivity', 2.46484, 'mask_q', 0.194268, 'mask_self', 3.17883 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'Foley';
fitseq{t}.test_set = 'foley';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 1, 'mask_xo', 1, 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xc', -4  };
t = t + 1;

fitseq{t}.name = '4AFC full results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2.4 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xc', -4, 'mask_xo', -4, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC full results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 0, 'mask_xo', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xc', -4, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC full results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 0, 'mask_xo', 0, 'mask_xc', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'peak_sensitivity', 2.46484 };
t = t + 1;

fitseq{t}.name = '4AFC full results';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 0, 'mask_xo', 0, 'mask_xc', 0, 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t + 1;
end

if( 0 )
fitseq{t}.name = '4AFC Foley';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xc', -4, 'mask_q', 0.236381, 'mask_self', 2.14106, 'mask_xo', 1.80082 };
t = t + 1;

fitseq{t}.name = '4AFC Foley';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'peak_sensitivity', 2.46484, 'mask_xc', -4 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_q', 0.236381, 'mask_self', 2.14106, 'mask_xo', 1.80082 };
t = t + 1;

fitseq{t}.name = '4AFC 4 orient';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.21349, 'mask_self', 2, 'peak_sensitivity', 2.46484 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', false, 'mask_xc', -4, 'mask_xo', -4 };
t = t + 1;

fitseq{t}.name = '4AFC 4 orient and xc';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.247355, 'mask_self', 2.909, 'peak_sensitivity', 2.46484, 'mask_xc', 0 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', false, 'mask_xo', -4 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = '4AFC 4 orient and xc';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.28102, 'mask_self', 3.5562, 'peak_sensitivity', 2.57706, 'mask_xc', -2 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', false, 'mask_xo', -4 };
t = t + 1;

fitseq{t}.name = '4AFC 4 orient and xc pool';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.28102, 'mask_self', 3.5562, 'peak_sensitivity', 2.57706 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', true, 'mask_xo', -4, 'mask_xc', -4 };
t = t + 1;

fitseq{t}.name = 'foley and complex_masking';
fitseq{t}.test_set = { 'complex_masking', 'foley' };
fitseq{t}.fit_params = { 'mask_q', 0.236381, 'mask_self', 2.14106, 'mask_xo', 1.80082, '*peak_sensitivity', [2.4267 2.5] };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'foley and complex_masking';
fitseq{t}.test_set = { 'complex_masking', 'foley' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'mask_q', 0.16585, 'mask_self', 0.152235, 'mask_xo', 0.104886, '*peak_sensitivity', [ 3.94329 1.9517 ] };
t = t + 1;

fitseq{t}.name = 'foley and complex_masking';
fitseq{t}.test_set = { 'complex_masking', 'foley' };
fitseq{t}.fit_params = { 'mask_q', 0.16585, 'mask_self', 0.152235, 'mask_xo', 0.104886, '*peak_sensitivity', [ 2.6 1.9517 ], 'mask_xc', -1 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false, 'orient_count', 4 };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'detection';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.8 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'mask_q', 0.182697, 'mask_self', 0.19461, 'mask_xo', 0.128227, 'mask_xc', -0.140974 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'with detection';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.339807, 'mask_self', 0, 'peak_sensitivity', 2.0027, 'mask_xo', 0, 'mask_xc', 0 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', false };
t = t + 1;


fitseq{t}.name = 'with detection';
fitseq{t}.test_set = 'complex_masking';
fitseq{t}.fit_params = { 'mask_q', 0.339807, 'mask_self', 0, 'peak_sensitivity', 2.0027, 'mask_xo', 0, 'mask_xc', 0 };
fitseq{t}.extra_options = { 'orient_count', 4, 'do_spatial_pooling', true };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'fixed multicsf';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'grass' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.5 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'mask_q', 0.182697, 'mask_self', 0.19461, 'mask_xo', 0.128227, 'mask_xc', -0.14097, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'multicsf noise';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'noise_peak' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.5 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'mask_q', 0.339807, 'mask_self', 1.6026, ...
    'mask_xo', -4, 'mask_xc', -4, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'multicsf noise';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'noise' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...
    'mask_q', 0.281355, 'mask_self', -0.158599, ...
    'mask_xo', -4, 'mask_xc', -4, 'peak_sensitivity', 2.087891, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'test';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'single' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...
    'mask_q', 0.281355, 'mask_self', -0.158599, ...
    'mask_xo', -4, 'mask_xc', -4, 'peak_sensitivity', 2.087891, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'det low mask';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'low_mask' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.087891 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...
    'mask_q', 0.281355, 'mask_self', -0.158599, ...
    'mask_xo', -4, 'mask_xc', -4, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf mask';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'low_mask' };
fitseq{t}.fit_params = { 'mask_q', 0.281355, 'mask_self', -0.158599 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'peak_sensitivity', 2.44512, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;

fitseq{t}.name = 'csf mask';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'low_mask' };
fitseq{t}.fit_params = { 'mask_q', 0.281355, 'mask_self', -0.5658599, 'mask_xn', -1 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'peak_sensitivity', 2.44512, ...
    'mask_xo', -4, 'mask_xc', -4, ...
     'csf_epsilon', log10(0.9), 'csf_lf_slope', log10(0.3), 'csf_peak_shift', log10(0.3), 'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'csf' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'peak_sensitivity', 2.48526, 'csf_epsilon', 0.00931272, 'csf_peak_shift', -0.563831, 'csf_lf_slope', -10.9297, ...
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf adapt';
fitseq{t}.test_set = { 'csf_adapt' };
%fitseq{t}.subset = { 'peaks' };
%fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.76511, 'tvi_slope_1', -0.193407, 'tvi_slope_2', -0.0838002, 'csf_epsilon', 0.00931272, 'csf_peak_shift', -0.563831, 'csf_lf_slope', -1 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf adapt';
fitseq{t}.test_set = { 'csf_adapt' };
%fitseq{t}.subset = { 'peaks' };
%fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.88722 }
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'tvi_slope_1', -5.14787, 'tvi_slope_2', 0.53542, 'csf_epsilon', -0.228292, 'csf_peak_shift', -0.251088, 'csf_lf_slope', -0.381307, 'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf adapt new';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.subset = { 'peak' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.88722 }
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'tvi_slope_1', -5.14787, 'tvi_slope_2', 0.53542, 'csf_epsilon', -0.228292, 'csf_peak_shift', -0.251088, 'csf_lf_slope', -0.381307, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf adapt new';
fitseq{t}.test_set = { 'csf_adapt' };
%fitseq{t}.subset = { '200' };
%fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.78276, 'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, 'tvi_slope_1', -5.14787, 'tvi_slope_2', 0.53542 }
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...    
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.411, 'cvi_sens_drop', log10(0.05304), 'cvi_trans_slope', log10(0.77948), 'cvi_low_slope', log10(1.16627) };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.fit_params = { 'mask_self', 1.45118, 'peak_sensitivity', 2.62292 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.707427, 'cvi_trans_slope', 0.952441, 'cvi_low_slope', -1.23294, ...
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'csf_uniform' };
fitseq{t}.fit_params = { 'mask_self', 0.57 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.707427, 'cvi_trans_slope', 0.952441, 'cvi_low_slope', -1.23294, ...
    'csf_stim_area', 0, 'peak_sensitivity', 2.81964  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.707427, 'cvi_trans_slope', 0.952441, 'cvi_low_slope', -1.23294, ...
    'mask_self', 0.57, ...
    'csf_stim_area', 0  };
t = t + 1;

fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'blackwell' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.707427, 'cvi_trans_slope', 0.952441, 'cvi_low_slope', -1.23294, ...
    'mask_self', 0.57, ...
    'csf_stim_area', 0  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi new meas';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.411, 'cvi_sens_drop', log10(0.05304), 'cvi_trans_slope', log10(0.77948), 'cvi_low_slope', log10(1.16627) };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;

fitseq{t}.name = 'new cvi new meas';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.411, 'cvi_sens_drop', log10(0.05304), 'cvi_trans_slope', log10(0.77948), 'cvi_low_slope', log10(1.16627), 'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi new meas';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.subset = { 'test' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.65832, 'cvi_sens_drop', 0.549951, 'cvi_trans_slope', -0.3327, 'cvi_low_slope', 0.0304674, 'csf_peak_shift_lum', 2.12272, ...
    'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi new meas';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.65854, 'cvi_sens_drop', 0.547494, ...
    'cvi_trans_slope', -0.333315, 'cvi_low_slope', 0.0316663, 'csf_peak_shift_lum', 2.12317, ...
    'csf_peak_shift_slope', log10( 0.15 ) };

fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'blackwell' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.573873, 'cvi_trans_slope', -0.308955, 'cvi_low_slope', 0.0229909, 'csf_peak_shift_lum', 2.3977, 'csf_peak_shift_slope', -0.91242, ...    
    'mask_self', 0.57, ...
    'csf_stim_area', 0  };
t = t + 1;

fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, ...
    'cvi_sens_drop', 0.573873, 'cvi_trans_slope', -0.308955, 'cvi_low_slope', 0.0229909, 'csf_peak_shift_lum', 2.3977, 'csf_peak_shift_slope', -0.91242, ...    
    'csf_stim_area', 0  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi new meas';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.65854, 'cvi_sens_drop', 0.547494, ...
    'cvi_trans_slope', -0.333315, 'cvi_low_slope', 0.0316663, 'csf_peak_shift_lum', 1.6, ...
    'csf_peak_shift_slope', -0.62 };

fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'csf_epsilon', -0.546385, 'csf_peak_shift', 0.0573412, 'csf_lf_slope', -0.844601, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', false, 'do_cortex', false, ...                       
    'csf_stim_area', 0,   };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'csf_uniform' };
fitseq{t}.fit_params = { 'mask_self', 0.57, 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.81964 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 0.57 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.88, 'mask_self', 0.57, 'ibf_fix', 0.321678 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new cvi';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.88 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ... 
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 1.45118, ...
    'do_masking', 0, 'do_cortex', 0 };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'CHDRVDP transfer';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.727, ...
    'cvi_sens_drop', 0.411792, 'cvi_trans_slope', 0.014364, 'cvi_low_slope', -0.00890444, ...
    'rod_sensitivity', -0.399808, 'cvi_sens_drop_rod', -0.562872 };
fitseq{t}.extra_options = { 'do_cortex', false, 'do_masking', false };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'CHDRVDP transfer';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.subset = { '002' };
fitseq{t}.fit_params = { ...
    'csf_rod_f_max', 0.15, 'csf_rod_s', -0.266858, ...
    'rod_sensitivity', -0.356715 ...
    };
fitseq{t}.extra_options = { 'do_cortex', false, 'do_masking', false, ...
    'peak_sensitivity', 2.52956, ...
    'cvi_sens_drop', 0.585418, 'cvi_trans_slope', 0.0115829, 'cvi_low_slope', -0.00591193, ...
    'cvi_sens_drop_rod', -0.560917, ...
    };
t = t + 1;
end

if( 0 ) 
fitseq{t}.name = 'CHDRVDP transfer';
fitseq{t}.test_set = { 'csf_adapt', 'modelfest' };
fitseq{t}.subset = { '20', 'gabor' };
fitseq{t}.fit_params = { '*peak_sensitivity', [2.52956 2], ...
    'csf_m1_f_max', 0.425509, 'csf_m1_s', -0.227224, ...
    };
fitseq{t}.extra_options = { 'do_cortex', false, 'do_masking', false, ...
    'cvi_sens_drop', 0.585418, 'cvi_trans_slope', 0.0115829, 'cvi_low_slope', -0.00591193, ...
    'cvi_sens_drop_rod', -0.560917, ...
    'csf_rod_f_max', 0.16956, 'csf_rod_s', -0.281301, 'rod_sensitivity', -0.277614, ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'CHDRVDP transfer';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity',  2.51689, ...
    'cvi_sens_drop', 0.585418, 'cvi_trans_slope', 0.0115829, 'cvi_low_slope', -0.00591193, ...
    'cvi_sens_drop_rod', -0.560917, 'rod_sensitivity', -0.277614 ...
    };
fitseq{t}.extra_options = { 'do_cortex', false, 'do_masking', false, ...
    'csf_m1_f_max', 0.451795, 'csf_m1_s', -0.265702, ...
    'csf_rod_f_max', 0.16956, 'csf_rod_s', -0.281301, ...
    };
t = t + 1;
end

if( 0 )
    
    fitseq{t}.name = 'CHDRVDP transfer';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.21957, ...
    'cvi_sens_drop_M', 0.600021, 'cvi_trans_slope_M', 0.037386, 'cvi_low_slope_M', -0.00663661, ...
    'rod_sensitivity', -0.33877, 'cvi_sens_drop_rod', -0.576307 };
fitseq{t}.extra_options = { 'do_cortex', false, 'do_masking', false, ...
     };    
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'masking';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.fit_params = { 'mask_q', 0.281355, 'mask_self', 0.57 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, ...
    'peak_sensitivity', 2.461080, ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4 };
t = t + 1;

fitseq{t}.name = 'masking';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.fit_params = { ...
    'mask_xo', -4, 'mask_xc', -4, 'mask_xn', -4, 'mask_q', 0.281355, 'mask_self', 0.57 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'orient_count', 4, 'peak_sensitivity', 2.461080 };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'test';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.2 };
fitseq{t}.extra_options = { };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'noise detection';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.fit_params = { 'mask_q', 0.21349 };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.576443 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'noise detection';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.fit_params = { 'mask_xn', -0.5 };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.576443 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flattening';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'csf_flat' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.576443 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new exp';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'masking' };
fitseq{t}.fit_params = { 'mask_self', 0.57 };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.576443  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new exp';
fitseq{t}.test_set = { 'complex_masking' };
%fitseq{t}.subset = { 'masking' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.576443, 'mask_self', 1.28962  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new exp';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.subset = { 'csf200' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.576443};
fitseq{t}.extra_options = { 'mask_self', 1.28962, 'csf_m1_s_low', -0.0736186  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new exp';
fitseq{t}.test_set = { 'lowfreq' };
%fitseq{t}.subset = { 'csf002' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'mask_self', 1.28962, 'csf_m1_s_low', -0.0736186, ...
    'peak_sensitivity', 2.67306, 'csf_rod_s_low', -0.0266858  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'test fixed spectral emission';
fitseq{t}.test_set = { 'csf_adapt' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.20601  };
fitseq{t}.extra_options = { };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'wrong spectral emission';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.5507 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'rod csf';
fitseq{t}.test_set = { 'lowfreq', 'csf_adapt' };
fitseq{t}.subset = { '002_csf', '002_csf' };
fitseq{t}.fit_params = { '*peak_sensitivity', [2.61135 2.61135], ...
    'csf_rod_s_high', -0.246004, 'csf_rod_f_max', 0, ...
    'csf_rod_s_low', 1.44942, 'csf_rod_exp_low', log10(2) };
fitseq{t}.extra_options = { };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'rod csf';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.subset = { '002_csf' };
fitseq{t}.fit_params = { 'peak_sensitivity', [2.61135] };
fitseq{t}.extra_options = { 'csf_rod_f_max', 0, 'do_cortex', false, ...
    'csf_rod_s_high', -0.246004, ...
    'csf_rod_s_low', 1.44942, 'csf_rod_exp_low', log10(2) };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'rod csf';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.subset = { '002_csf' };
fitseq{t}.fit_params = { 'peak_sensitivity', [2.61135], ...
    'csf_rod_s_low', 1.44942, 'csf_rod_exp_low', log10(0.5), 'csf_rod_f_max', log10(2) };
fitseq{t}.extra_options = { 'csf_rod_s_high', -0.246004 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'rod pooling';
fitseq{t}.test_set = { 'lowfreq', 'csf_adapt' };
fitseq{t}.subset = { '002_pooling', '002_csf' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.6, ...
    'si_slope', 2, 'si_sigma', -0.705837, 'csf_rod_s_low', -1.26802, 'csf_rod_exp_low', -0.924021, 'csf_rod_f_max', 0.188232, ...
    'csf_rod_s_high', -0.246004 };
fitseq{t}.extra_options = { };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'test';
fitseq{t}.test_set = { 'lowfreq', 'csf_adapt' };
fitseq{t}.subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.09218, 'si_slope', 3.50036, 'si_sigma', -0.596421, 'csf_rod_s_low', -0.307549, 'csf_rod_exp_low', -2.19918, 'csf_rod_f_max', -0.0279971, 'csf_rod_s_high', -0.215146 };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'full_freq';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.subset = { '002_pooling' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.09218, ...
    'si_slope', 3.50036, 'si_sigma', -0.596421, ...
    'csf_rod_s_low', -0.307549, 'csf_rod_exp_low', -2.19918, ...
    'csf_rod_f_max', -0.0279971, 'csf_rod_s_high', -0.215146 };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'full_freq';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.subset = { '150_pooling' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.90963, ...
    'csf_m1_f_max', 0.425509, 'csf_m1_s_high', -0.227224, ...
    'csf_m1_s_low', -0.227224, 'csf_m1_exp_low', log10( 2 ), ...
     };
fitseq{t}.extra_options = { 'si_slope', 3.59158, 'si_sigma', -0.683811, ...
    'csf_rod_s_low', -0.00685422, 'csf_rod_exp_low', -0.432322, ...
    'csf_rod_f_max', -0.152939, 'csf_rod_s_high', -0.181056, ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'full_freq';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.96139, ...
    'csf_m1_f_max', 0.375621, 'csf_m1_s_high', -0.234519, ...
    'csf_m1_s_low', -0.397492, 'csf_m1_exp_low', -0.0356537, ...
    'si_slope', 3.59158, 'si_sigma', -0.683811, ...
    'csf_rod_s_low', -0.00685422, 'csf_rod_exp_low', -0.432322, ...
    'csf_rod_f_max', -0.152939, 'csf_rod_s_high', -0.181056, ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'full_freq';
fitseq{t}.test_set = { 'lowfreq' };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.98512, ...
    'cvi_sens_drop', -0.200166, 'cvi_trans_slope', 0.0270868, ...
    'cvi_low_slope', -0.00865849, 'rod_sensitivity', -0.551672, ...
    'cvi_sens_drop_rod', -0.654264 };
fitseq{t}.extra_options = { ...
    'csf_m1_f_max', 0.375621, 'csf_m1_s_high', -0.234519, ...
    'csf_m1_s_low', -0.397492, 'csf_m1_exp_low', -0.0356537, ...
    'si_slope', 3.59158, 'si_sigma', -0.683811, ...
    'csf_rod_s_low', -0.00685422, 'csf_rod_exp_low', -0.432322, ...
    'csf_rod_f_max', -0.152939, 'csf_rod_s_high', -0.181056, ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'full_freq';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { ...
    'peak_sensitivity', 2.98878, ...
    'cvi_sens_drop', 0.064373, 'cvi_trans_slope', 0.0618912, ...
    'cvi_low_slope', -0.00198577, 'rod_sensitivity', -0.543963, ...
    'cvi_sens_drop_rod', -0.757599, ...
    'csf_m1_f_max', 0.375621, 'csf_m1_s_high', -0.234519, ...
    'csf_m1_s_low', -0.397492, 'csf_m1_exp_low', -0.0356537, ...
    'si_slope', 3.59158, 'si_sigma', -0.683811, ...
    'csf_rod_s_low', -0.00685422, 'csf_rod_exp_low', -0.432322, ...
    'csf_rod_f_max', -0.152939, 'csf_rod_s_high', -0.181056, ...
    };
t = t + 1;

end


if( 0 )
fitseq{t}.name = 'daly_csfla';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.80896, 'si_slope', log10(2), 'si_sigma', -0.683811, ...
    'csf_peak_shift', 0.0661454, 'csf_peak_shift_lum', 3.01981 };
fitseq{t}.extra_options = {  ...
    'cvi_sens_drop', 0.0704457, 'cvi_trans_slope', 0.0626528, ...
    'cvi_low_slope', -0.00222585, 'rod_sensitivity', -0.383324, ...
    };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf_fit';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'reduced' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = {  'peak_sensitivity', 2.0, ...
    'si_slope', 3.59158, 'si_sigma', -0.683811, ...
'rod_sensitivity', -0.256525, ...
'csf_rod_f_max', 0.531484, ...
'csf_rod_s_low', -0.222023, ...
'csf_rod_exp_low', 0.209838, ...
'csf_rod_s_high', -0.355444, ...
'csf_m1_f_max', 0.69026, ...
'csf_m1_s_low', -0.27498, ...
'csf_m1_exp_low', 0.16507, ...
'csf_m1_s_high', -0.316924, ...
'cvi_sens_drop', 0.430262, ...
'cvi_trans_slope', 0.00713411, ...
'cvi_low_slope', 0.864721, ...
'cvi_sens_drop_rod', 0.56604 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'no csf';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'nohair' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -1.587195, };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304, ...
    'mask_xc', -4, 'mask_xn', -4 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.43304 };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -1.378 };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304, ...
    'mask_xc', -4, 'mask_xn', -4 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -2, 'mask_xn', -1};
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304, ...
    'mask_xc', -4 };
t = t + 1;

fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -1, 'mask_xn', -2 };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304, ...
    'mask_xc', -4 };
t = t + 1;

end


if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'hair' };
%fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304, ...
    'mask_xc', -4, 'mask_self', -4, 'mask_xn', -4 };
t = t + 1;
end


if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -2, 'mask_xo', -2, 'mask_xc', -2 };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304  };
t = t + 1;

end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304 };
t = t + 1;
end

if( 0)
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -1.42446, 'mask_xn', -1.95038 };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'csf flatten';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'no_h6' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'mask_self', -2, 'mask_xn', -1, 'mask_q', 0.21349 };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.43304 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'high_freq' };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.119334  };
t = t + 1;
end


if( 0 )
    
fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'test' };
fitseq{t}.test_subset = { 'test' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.119334 };
t = t + 1;
end

if( 0 )
    
fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'high_freq_si' };
fitseq{t}.test_subset = { 'high_freq_si' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.119334 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'blackwell' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'color_glare' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'black_level_complex' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;

fitseq{t}.name = 'new model';
fitseq{t}.test_set = { 'rovamo' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.119334 };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'masking fit';
fitseq{t}.test_set = { 'complex_masking', 'complexfest', 'foley' };
fitseq{t}.fit_params = { '*peak_sensitivity', [4.119334 4.119334 4.119334], 'mask_self', -1.3585, 'mask_xn', -0.333187 };
fitseq{t}.extra_options = { 'mask_q', 0.21349   };
t = t + 1;

fitseq{t}.name = 'masking fit';
fitseq{t}.test_set = { 'complex_masking', 'complexfest', 'foley' };
fitseq{t}.fit_params = { '*peak_sensitivity', [4.119334 4.119334 4.119334], 'mask_self', -1.3585, 'mask_xn', -0.333187, 'mask_q', 0.21349  };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'masking fit';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.60825, ...
    'mask_self', -1.3585, 'mask_xo', -1, 'mask_c', 0.21349  };
fitseq{t}.extra_options = { 'mask_xc', -3 };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'masking fit';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.33174, 'mask_xo', -1.46812, 'mask_self', -1.51443, 'mask_xc', -3, 'mask_q', 0.21349  };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'masking fit';
fitseq{t}.test_set = { 'complex_masking', 'complexfest' };
fitseq{t}.fit_params = { '*peak_sensitivity', [4.33174 4.33174], 'mask_xo', -3.4278, 'mask_self', -2.4396, 'mask_xc', -9.9794, 'mask_q', 0.30028  };
fitseq{t}.extra_options = {  };
t = t + 1;
end

if( 0 )
fitseq{t}.name = 'steerpyr csf';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { '2_csf' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.0 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'psych_func_slope', log10(3.5), ...
    'si_sigma', 0.0680129, 'si_slope', -1.15162
    };
end

if( 0 )
fitseq{t}.name = 'steerpyr csf';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'si_sigma', 0, 'si_slope', log10(2), 'peak_sensitivity', 3.7 };
fitseq{t}.extra_options = { 'mask_xo', -4.14329, 'mask_self', -2.94557, 'mask_xc', -11.9616, 'mask_q', 0.35254, ...
    'do_spatial_pooling', true, 'do_masking', true, 'do_otf', true, 'do_cortex', true, ...
    'mask_p', 0, 'ibf_fix', 0, 'psych_func_slope', log10(3.5) ...
    };
end

if( 0 )
fitseq{t}.name = 'steerpyr csf';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.7 };
fitseq{t}.extra_options = { };
end

if( 0 )
fitseq{t}.name = 'steerpyr csf';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.601875 };
fitseq{t}.extra_options = { 'psych_func_slope', log10(3.5) };
end

if( 0 )
fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', 0 };
fitseq{t}.extra_options = { 'si_slope', log10(2) };
end

if( 0 )
fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', 0, 'si_slope', log10(1) };
fitseq{t}.extra_options = {  };
t = t+1;

fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', -1, 'si_slope', log10(2) };
fitseq{t}.extra_options = {  };
t = t+1;

fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', 0, 'si_slope', log10(0.1) };
fitseq{t}.extra_options = {  };
t = t+1;

fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', 0, 'si_slope', log10(3) };
fitseq{t}.extra_options = {  };
t = t+1;

fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', log10(2), 'si_slope', log10(1) };
fitseq{t}.extra_options = {  };
t = t+1;

fitseq{t}.name = 'steepyr si';
fitseq{t}.test_set = { 'rovamo' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3, 'si_sigma', log10(2), 'si_slope', log10(1) };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'well';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = { 'well' };
fitseq{t}.test_subset = { 'well' };
fitseq{t}.fit_params = {  };
%fitseq{t}.fit_params = { 'peak_sensitivity', 4.2, 'otf_ijspeert_p1', 0.061466549455263, 'otf_ijspeert_p2', 0.99727370023777070 };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.2 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complex_masking', 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 4.15863 4.11458 ], ...
    'psych_func_slope',  log10(3.5) };
fitseq{t}.extra_options = { 'mask_self', -3.16619, 'mask_xo', -3.55189, 'mask_q', 0.276424 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.05666, 'mask_xn', -2.45831, 'mask_self', -11.6602, 'mask_xo', -2.62666, 'mask_q', -0.0911447 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.05666, 'mask_xn', -4.45831, ...
    'mask_self', -3.16619, 'mask_xo', -4.55189, 'mask_q', 0.276424 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.11458, ...
     'mask_self', -3.16619, 'mask_q', 0.276424  };
fitseq{t}.extra_options = { 'mask_xo', -12, 'mask_xn', -12 };
t = t+1;

fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.11458, ...
     'mask_self', -3.16619, 'mask_xo', -3.55189, 'mask_q', 0.276424  };
fitseq{t}.extra_options = { 'mask_xn', -12 };
t = t+1;

fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.11458, ...
     'mask_self', -3.16619, 'mask_xo', -3.55189, 'mask_xn', -4.45831, 'mask_q', 0.276424  };
fitseq{t}.extra_options = { };
t = t+1;

fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [4.11458 3.5], ...
     'mask_self', -3.16619, 'mask_xo', -3.55189, 'mask_xn', -4.45831, 'mask_q', 0.276424  };
fitseq{t}.extra_options = { };
t = t+1;
end


if( 0 )
fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complex_masking' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.11458 };
fitseq{t}.extra_options = { 'mask_self', -0.302419, 'mask_q', 0.402704, 'mask_xo', -12, 'mask_xn', -12 };
t = t+1;

fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.5 };
fitseq{t}.extra_options = { 'mask_self', -0.302419, 'mask_q', 0.402704, 'mask_xo', -12, 'mask_xn', -12 };
t = t+1;


fitseq{t}.name = 'steepyr masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.25849, 'mask_self', -0.302419, 'mask_q', 0.402704, 'mask_xo', -2  };
fitseq{t}.extra_options = { 'mask_xn', -12 };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'steepyr masking pf=2.0';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -2.48806, 'mask_xn', -3.17857, ...
    'mask_q', 0.0807796, 'psych_func_slope',  log10(2.0), 'noise_model', false  };
t = t+1;

fitseq{t}.name = 'steepyr masking pf=4.5';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -2.48806, 'mask_xn', -3.17857, ...
    'mask_q', 0.0807796, 'psych_func_slope',  log10(4.5), 'noise_model', false };
t = t+1;

fitseq{t}.name = 'steepyr masking q=1';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -2.48806, 'mask_xn', -3.17857, ...
    'mask_q', 0, 'noise_model', false };
t = t+1;

fitseq{t}.name = 'steepyr masking nm-test';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 4.10026, 'mask_self', -3.20741, 'mask_xo', -2.48806, 'mask_xn', -3.17857, ...
    'mask_q', 0.0807796, 'noise_model', true };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking no xn';
fitseq{t}.test_set = { 'complexfest', 'complex_masking', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 4.07916 4.13703 3.43542 ], ...
    'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_q', 0.0971074 };
fitseq{t}.extra_options = { 'noise_model', true, 'mask_xn', -12 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking test p';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.07916, ...
    'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, 'mask_q', 0.0971074, 'mask_p', 0 };
fitseq{t}.extra_options = { 'noise_model', true };
t = t+1;

fitseq{t}.name = 'steepyr masking test p';
fitseq{t}.test_set = { 'complexfest', 'complex_masking', 'foley', 'modelfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 4.07916 4.13703 3.43542 4], ...
    'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, 'mask_q', 0.0971074, 'mask_p', 0 };
fitseq{t}.extra_options = { 'noise_model', true };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'steepyr masking xon masking';
fitseq{t}.test_set = { 'complexfest', 'complex_masking', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 4.07916 4.13703 3.43542 ], ...
    'mask_self', -2.87647, 'mask_xo', -2.6, 'mask_xon', -2.3, 'mask_q', 0.0971074 };
fitseq{t}.extra_options = { 'noise_model', true, 'mask_xn', -12 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test blackwell';
fitseq{t}.test_set = { 'blackwell' };
fitseq{t}.subset = { 't30' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.07916 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test color_glare';
fitseq{t}.test_set = { 'color_glare' };
fitseq{t}.subset = { 'w100' };
fitseq{t}.test_subset = { 'w100' };
fitseq{t}.fit_params = { 'peak_sensitivity', 4 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'blnoise';
fitseq{t}.test_set = { 'csfflat' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'masking for jpeg';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { 'nosin' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4, 'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, ...
    'mask_q', 0.0971074 };
fitseq{t}.extra_options = { };
t = t+1;

fitseq{t}.name = 'masking for jpeg';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = { 'nosin', '', '' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4, 'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, ...
    'mask_q', 0.0971074 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csfla new data';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { '2peak' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.50095 };
fitseq{t}.extra_options = { 'rod_sensitivity', 0 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new csf fit data';
fitseq{t}.test_set = { 'color_glare' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.91875, 'rod_sensitivity', 0 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(2), 'si_ampl', 1, 'peak_sensitivity', 3.0  };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(4), 'si_ampl', 1, 'peak_sensitivity', 3.0  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(0.8), 'si_ampl', 0, 'si_exp', log10(1/7), 'peak_sensitivity', 3.0  };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(0.8), 'si_ampl', 0, 'si_exp', log10(1/14), 'peak_sensitivity', 3.0  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.1 };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(8), 'si_ampl', log10(5), 'si_exp', log10(1/3.5)  };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.1 };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(16), 'si_ampl', log10(5), 'si_exp', log10(1/3.5)  };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'peaks' };
fitseq{t}.test_subset = { 'si' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.1 };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(4), 'si_ampl', log10(5), 'si_exp', log10(1/7)  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si8' };
fitseq{t}.test_subset = { 'si8' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.1 };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(2), 'si_ampl', log10(1), 'si_exp', log10(1/7)  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'masking and SI';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4, 'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, ...
    'mask_q', 0.0971074 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t+1;

fitseq{t}.name = 'masking and SI';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4, 'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, ...
    'mask_q', 0.0971074 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t+1;

fitseq{t}.name = 'masking and SI';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 4, 'mask_self', -2.87647, 'mask_xo', -2.13182, 'mask_xn', -2.97037, ...
    'mask_q', 0.0971074, 'si_sigma', log10(2) };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'si_slope', log10(2) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { 'si8' };
fitseq{t}.test_subset = { 'si8' };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.1 };
fitseq{t}.extra_options = { 'si_slope', log10( 2 ), 'si_sigma', log10(2), 'si_ampl', log10(1), 'si_exp', log10(1/7)  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2, 'si_sum_slope', log10( 3.5 ) };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'rovamo' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
fitseq{t}.extra_options = { 'si_sum_slope', log10( 3.5 ) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'modelfest', 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [1.9 1.7]  };
fitseq{t}.extra_options = { 'psych_func_slope', log10(3.5) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { 'low_mask' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 1.5, 'mask_self', 0, ...
    'mask_xo', -1, 'mask_q', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'foley study q0';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911, ...
    'peak_sensitivity', 2.15, 'mask_self', 0, ...
    'mask_xo', -0.5, 'mask_q', 0 };
t = t+1;

fitseq{t}.name = 'foley study q2';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911, ...
    'peak_sensitivity', 2.15, 'mask_self', 0, ...
    'mask_xo', -0.5, 'mask_q', log10(2) };
t = t+1;

fitseq{t}.name = 'foley study q05';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911, ...
    'peak_sensitivity', 2.15, 'mask_self', 0, ...
    'mask_xo', -0.5, 'mask_q', log10(0.5) };
t = t+1;

fitseq{t}.name = 'foley study xo0';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911, ...
    'peak_sensitivity', 2.15, 'mask_self', 0, ...
    'mask_xo', -8, 'mask_q', 0 };
t = t+1;

fitseq{t}.name = 'foley study ms4';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'mask_xn', -8.97911, ...
    'peak_sensitivity', 2.15, 'mask_self', log10(4), ...
    'mask_xo', -8, 'mask_q', 0 };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2.11134 2.44692 1.5], 'mask_self', -1.87647, ...
    'mask_xo', -2.63755, 'mask_xn', -3.97911, 'mask_q', 0 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true };
t = t+1;

fitseq{t}.name = 'new SI';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 4.11134 4.44692 3.5], 'mask_self', -1.87647, ...
    'mask_xo', -2.63755, 'mask_xn', -3.97911, 'mask_q', 0 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'foley study fit';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = { 'no45_no_dip' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'mask_self', -1.11623, 'mask_xo', -1.61821 , ...
    'mask_p', log10(2.4), ...
    'mask_q', log10(2) };
fitseq{t}.extra_options = { 'mask_xn', -8.97911, 'do_spatial_pooling', false, 'peak_sensitivity', 2.76883, 'psych_func_slope', log10(3.5) };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'foley study fit and SI';
fitseq{t}.test_set = { 'foley', 'complexfest' };
fitseq{t}.subset = { 'no45_no_dip', 'sz05' };
fitseq{t}.test_subset = { '', 'sz05' };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'mask_self', 3.71152, 'mask_xo', 0.517287, 'mask_p', 0.95218, 'mask_q', 0.821346, '*peak_sensitivity', [ 2.04042 1.87535 ], ...
    'mask_xn', -8.97911, 'do_spatial_pooling', true, 'psych_func_slope', log10(3.5) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'foley study fit and SI';
fitseq{t}.test_set = { 'foley', 'complexfest' };
fitseq{t}.subset = { 'no45_no_dip', 'sz05' };
fitseq{t}.test_subset = { '', 'sz05' };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2.04042 1.87535 ], 'mask_self', 3.71152, 'mask_xo', 0.517287 };
fitseq{t}.extra_options = { 'mask_p', 0.296185, 'mask_q', 0.377833, ...
    'mask_xn', -8.97911, 'do_spatial_pooling', true, 'psych_func_slope', log10(3.5) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test fit';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', [ 2.81811 ], ...
    'mask_self', 0.514555, 'mask_xo', -0.0708668, ...
    'mask_p', 0.682397, 'mask_q', 0.53929, ...
    'mask_xn', -8.97911, 'do_spatial_pooling', true, 'psych_func_slope', log10(3.5) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2.91136 3.25655 2.49236 ], ...
    'mask_self', 0.3, 'mask_xo', 0.1, 'mask_xn', 0 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2 2 ], ...
    'mask_self', -0.8, 'mask_xo', -1.24343, 'mask_xn', -0.802383 };
fitseq{t}.extra_options = { 'mask_p', 0.296185, 'mask_q', 0.377833 };
t = t+1;

fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2 2 ], ...
    'mask_self', -0.8, 'mask_xo', -1.24343, 'mask_xn', -0.802383, 'mask_q', 0.377833 };
fitseq{t}.extra_options = { 'mask_p', log10(3.5) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2.81811 3.17601 2.62375 ], ...
    'mask_self', 0.514555, 'mask_xo', -0.0708668, 'mask_xn', -0.5, ...
    'mask_p', 0.682397, 'mask_q', 0.53929 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2 2 ], ...
    'mask_self', 0.00460951, 'mask_xo', -0.183741, 'mask_xn', -0.802383, 'mask_q', 0.190653 };
fitseq{t}.extra_options = { 'mask_p', log10(2.4) };
t = t+1;
end

if( 0) 
fitseq{t}.name = 'shallow pf';
fitseq{t}.test_set = { 'csfla', 'rovamo', 'modelfest' };
fitseq{t}.subset = { 'si', 'f0400', '' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { '*peak_sensitivity', [-0.108976 0 0], 'si_sigma', 1.77, 'psych_func_slope', log10(2) };
fitseq{t}.extra_options = { 'mask_p', log10(2) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'shallow pf';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', [0], 'psych_func_slope', log10(3.5) };
fitseq{t}.extra_options = { 'mask_p', log10(2), 'si_sigma', log10(7) };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'adpting lum';
fitseq{t}.test_set = { 'disks' };
fitseq{t}.subset = { 'test' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.092009 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'ct';
fitseq{t}.test_set = { 'ctimages' };
fitseq{t}.subset = { 'subset' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 1.47748, 'mask_p', 0.544068, ...
    'mask_self', 0.189065, 'mask_xo', 0.449199, 'mask_xn', 1.52512, 'mask_q', 0.49576 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'disk adapt';
fitseq{t}.test_set = { 'disks' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 1.8, 'otf_ijspeert_p1', 0.061466549455263, 'otf_ijspeert_p2', 0.99727370023777070 };
fitseq{t}.extra_options = { 'do_masking', false  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'disk adapt';
fitseq{t}.test_set = { 'disks' };
fitseq{t}.subset = { 'peak' };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 1.48 , 'do_otf', false, 'do_masking', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csfla new lum';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  }; %'peaks' '20_csf'
fitseq{t}.test_subset = {  }; %'002_csf'
fitseq{t}.fit_params = { 'peak_sensitivity', 2.4 };
fitseq{t}.extra_options = { }; 
end

if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2.2 2.2 2.2 ], ...
    'mask_self', 0.189065, 'mask_xo', 0.449199, 'mask_xn', 1.52512, 'mask_q', 0.49576 };
fitseq{t}.extra_options = {  };
t = t+1;
end

%'do_masking', false, ...
%    'do_mtf', true, 'psych_func_slope', 0, 'mask_p', 0, ...
%    'do_spatial_pooling', false }; %'peak_sensitivity', 4
% 'psych_func_slope', 0, 'mask_p', 0,
%    'do_spatial_pooling', false,  ...


if( 0 )
fitseq{t}.name = 'mask fit';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', [ 2.2 ], ...
    'do_spatial_pooling', false };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'scotopic';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.4 };
fitseq{t}.extra_options = {  };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'test aging';
fitseq{t}.test_set = { 'aging_sloane' };
fitseq{t}.subset = { }; %'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.050792 , 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, ...
    'do_cie_glare', false, 'do_mtf_aging', true };
%t = t+1;
end

%  'mask_self', 0.189065, 'mask_xo', 0.449199, 'mask_xn', 1.52512, 'mask_q', 0.49576

if( 0 )

    fitseq{t}.name = 'ct fit';
fitseq{t}.test_set = { 'ctimages' };
fitseq{t}.subset = { 'train' };
fitseq{t}.test_subset = { 'test' };
fitseq{t}.fit_params = { 'peak_sensitivity', 1.9, 'mask_self', 0.189065, 'mask_xo', 0.449199, 'mask_xn', 1.52512, 'mask_q', 0.49576 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'black_level' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.674357 };
fitseq{t}.extra_options = { 'mask_self', 0.184418, 'mask_xo', 0.44451, 'mask_xn', 1.45171, 'mask_q', 0.513536, ...
    'do_spatial_pooling', false };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'test color quantization';
fitseq{t}.test_set = { 'color_quantization_2b_diff_luma' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.277 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'do_masking', true, 'do_mtf', true, 'do_si_gauss', true };
t = t+1;

fitseq{t}.name = 'test color quantization';
fitseq{t}.test_set = { 'color_quantization_2b_diff_luma' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 4.277 };
fitseq{t}.extra_options = { 'do_spatial_pooling', true, 'do_masking', true, 'do_mtf', true, 'do_si_gauss', false };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test smallest field';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { 'gabor'  };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 3 };
fitseq{t}.extra_options = { };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test aging';
fitseq{t}.test_set = { 'aging_sloane' };
fitseq{t}.subset = { }; %'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', false, ...
    'do_cie_glare', false, 'do_mtf_aging', false, 'do_sl_unified', false, ...
    'aod_mod', 0.715131, 'peak_sensitivity', 2.13586, 'aesl_slope_age', -1.0862, 'aesl_slope_freq', -1.15295 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.86702 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'mask_xo', -5, 'mask_xn', -5, 'mask_self', -4 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.17559  }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_self', -0.518081, 'mask_xo', 0.656122, 'mask_xn', -8.68633, 'mask_p', 2.38073, 'mask_q', 2.33771};
t = t+1;

end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.96951, 'mask_self', -0.88114, 'mask_xo', -1, 'mask_xn', -1 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'pu_dilate', 3 };
t = t+1;

fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.96951, 'mask_self', -0.88114, 'mask_xo', -1, 'mask_xn', -1 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'pu_dilate', 4 };
t = t+1;

fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.96951, 'mask_self', -0.88114, 'mask_xo', -1, 'mask_xn', -1 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'pu_dilate', 5 };
t = t+1;

fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.96951, 'mask_self', -0.88114, 'mask_xo', -1, 'mask_xn', -1 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'pu_dilate', 6 };
t = t+1;

fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.96951, 'mask_self', -0.88114, 'mask_xo', -1, 'mask_xn', -1 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'mask_p', 0, 'mask_q', 0, 'pu_dilate', 7 };
t = t+1;

end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.17559, 'mask_self', -0.518081, 'mask_xo', 0.656122, 'mask_xn', -8.68633, 'mask_p', 2.38073, 'mask_q', 2.33771 }; 
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_spatial_pooling', false, ...
    'pu_dilate', 6 };
t = t+1;
end


if( 0 )
fitseq{t}.name = 'aging final';
fitseq{t}.test_set = { 'aging_sloane' };
fitseq{t}.subset = { 'no107' }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'aesl_slope_age', -2.856204, 'aesl_slope_freq', -2.821819 };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.055765, 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', true, ...
    'do_cie_glare', true, 'do_mtf_aging', false, 'do_slum', true, 'do_asl', false, ...
    'do_mtf_aging', false, ...
    'aod_mod', 1 }; % 'aesl_slope_age', -1.0862,

%

% 'aod_mod', 0.715131
t = t+1;
end


if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'foley' };
%fitseq{t}.test_set = { 'complexfest', 'foley' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
%fitseq{t}.fit_params = { '*peak_sensitivity', [2.98006 3] };
fitseq{t}.fit_params = { 'peak_sensitivity', [2.5], 'mask_self', 1.5, 'mask_xo', 1.5, 'mask_xn', 1.5, 'mask_q', 0.510761 };
%fitseq{t}.fit_params = { '*peak_sensitivity', [2.5 2.5], 'mask_self', 0.5, 'mask_xo', 0.5, 'mask_xn', 0.5, 'mask_q', 0.510761 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t+1; 

fitseq{t}.name = 'LMiNI';
fitseq{t}.test_set = { 'LMiNI' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.381250 };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'masking test';
fitseq{t}.test_set = { 'csfflat' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.50647400704 , 'mask_p', 0.61719590233 ,  'mask_self', -1.59580301391 ,  'mask_xo', -1.94916913117 ,  'mask_xn', 0.567230889547 ,  'mask_q', 0.218090130523 ,  'masking_model', 'add_norm' ,  'do_pu_dilate', false }
t = t+1;

fitseq{t}.name = 'masking test';
fitseq{t}.test_set = { 'complexfest' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = { };
fitseq{t}.fit_params = {  };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.50647400704 , 'mask_p', 0.61719590233 ,  'mask_self', -1.59580301391 ,  'mask_xo', -1.94916913117 ,  'mask_xn', 0.567230889547 ,  'mask_q', 0.218090130523 ,  'masking_model', 'add_norm' ,  'do_pu_dilate', false }
t = t+1;

end


if( 0 )
fitseq{t}.name = 'aging final';
fitseq{t}.test_set = { 'aging_sloane' };
fitseq{t}.subset = { 'no107' }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208, 'aesl_slope_freq', -2.711, 'aesl_base', -0.125539  }; %
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', true, ...
    'do_cie_glare', true, 'do_mtf_aging', false, 'do_slum', true, 'do_asl', false, ...
    'aod_mod', 1, 'do_spatial_pooling', false, 'pu_dilate', -1  }; % 'aesl_slope_age', -1.0862,
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csf test';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208  }; %
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', true, ...
    'do_cie_glare', false, 'do_mtf_aging', false, 'do_slum', true, 'do_asl', false, ...
    'aod_mod', 1, 'do_spatial_pooling', false, 'pu_dilate', -1, 'aesl_slope_freq', -2.711, 'aesl_base', -0.125539, 'do_si_gauss', true, 'disable_lowvals_warning', true   }; % 'aesl_slope_age', -1.0862,
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csf test';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208  }; %
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', true, ...
    'do_cie_glare', true, 'do_mtf_aging', false, 'do_slum', true, 'do_asl', false, ...
    'aod_mod', 1, 'do_spatial_pooling', true, 'pu_dilate', -1, 'aesl_slope_freq', -2.711, 'aesl_base', -0.125539, 'disable_lowvals_warning', true   }; % 'aesl_slope_age', -1.0862,
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csf test';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208  }; %
fitseq{t}.extra_options = { 'do_aslw', false, 'do_sl', false, 'do_aesl', true, 'do_aod', true, ...
    'do_cie_glare', true, 'do_mtf_aging', false, 'do_slum', true, 'do_asl', false, ...
    'aod_mod', 1, 'do_spatial_pooling', true, 'pu_dilate', -1, 'aesl_slope_freq', -2.711, 'aesl_base', -0.125539   }; % 'aesl_slope_age', -1.0862,
t = t+1;
end


if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'complexfest', 'foley' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [3.576875 3.576875], 'mask_self', 1.66823, 'mask_xo', 1.38364, 'mask_xn', -1.87114 };
fitseq{t}.extra_options = { 'do_spatial_pooling', false };
t = t+1;
end


if( 0 )
fitseq{t}.name = 'test jpeg';
fitseq{t}.test_set = { 'jpeg' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 1.8 };
fitseq{t}.extra_options = {};

t = t+1;
end

if( 0 )
fitseq{t}.name = 'test masking';
fitseq{t}.test_set = { 'foley' };
fitseq{t}.subset = { };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'mask_self', 1.66823, 'mask_xo', 1.38364 };
fitseq{t}.extra_options = { 'peak_sensitivity', 2.75, 'do_spatial_pooling', false, 'mask_xn', -4, ...
    'masking_model', 'no_csf_norm', 'do_si_gauss', false, 'si_mode', 'gauss_morph', 'masking_norm', -0.7, ...
    'masking_pool_size', 5, 'si_sigma', 0.446756423295, 'si_exp', 0.453049547035  };
t = t+1;
end


if( 0 )
fitseq{t}.name = 'fix base flicker';
fitseq{t}.test_set = { 'simple_masking_flicker' };
fitseq{t}.subset = { 'detection' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.0 };
fitseq{t}.extra_options = { };

%fitseq{t}.extra_options = { 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_slum', false, ...
%    'do_spatial_pooling', false, 'mask_xn', -5, ...
%    'masking_model', 'no_csf_norm', 'do_si_gauss', false, 'si_mode', 'gauss_morph', 'masking_norm', 0, ...
%    'masking_pool_size', 3, 'si_sigma', -0.210564695925, 'si_exp', 0.217555265379 };

t = t+1;
end

if( 0 )
fitseq{t}.name = 'lici flicker';
fitseq{t}.test_set = { 'lici_flicker' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { };
fitseq{t}.extra_options = { 'peak_sensitivity', 3.02060549191 ,  'mask_self', 3.02863048493 };

t = t+1;

end

if( 0 )
fitseq{t}.name = 'wavelet_vis';
fitseq{t}.test_set = { 'wavelet_vis' };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.02060549191 };
fitseq{t}.extra_options = {  };

end

if( 0 )
fitseq{t}.name = 'csf test';
fitseq{t}.test_set = { 'modelfest' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 3.3208  }; %
fitseq{t}.extra_options = { 'mask_self', 0.174985050237 ,  'si_sigma', -1.00669599058 ,  'mask_p', -0.397158595141 ,  'mask_q', -0.480439791725 ,  'psych_func_slope', 0.463204328192, ...
    'mask_xn', -5, 'mask_xo', -5, 'do_masking', true, 'do_mtf', true, 'ms_decomp', 'lpyr', 'si_mode', 'none', 'do_sprob_sum', true  }; % 'aesl_slope_age', -1.0862,
t = t+1;
end


if 0
fitseq{t}.name = 'spatial pooling';
fitseq{t}.test_set = { 'csfla', 'complexfest', 'rovamo' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [3.3208 3.3208 3.3208]  }; %
fitseq{t}.extra_options = { 'do_mtf', true, 'ms_decomp', 'lpyr', 'si_mode', 'none', 'do_sprob_sum', true  }; % 'aesl_slope_age', -1.0862,
t = t+1;
end

if( 0 )
fitseq{t}.name = 'csfla hdrvdp 3.0.4';
fitseq{t}.test_set = { 'csfla' };
fitseq{t}.subset = { }; % 'young'
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { 'peak_sensitivity', 2.4 }; %
fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_masking', false }; % 'aesl_slope_age', -1.0862,
t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and csfla hdrvdp-csf';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.4 2.4], 'mask_p', 0.467681,  'psych_func_slope', 0.328659 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true }; 
  t = t+1;
end


if( 0 )
fitseq{t}.name = 'mask fit new lowfreq masking';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*sensitivity_correction', [ -1 -1 -1 ], ...
    'mask_self', 2.1415, 'mask_xo', 1.49135, 'mask_xn', 0.604909, 'mask_q', 0.219427 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit ignore lowfreq';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*peak_sensitivity', [ 2 2.3 1.7 ], ...
    'mask_self', 2.1415, 'mask_xo', 1.49135, 'mask_xn', 0.604909, 'mask_q', 0.219427 };
fitseq{t}.extra_options = { 'ignore_freqs_lower_than', 1 };
t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and csfla hdrvdp-csf and aging all off';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.4 2.4], 'mask_p', 0.467681,  'psych_func_slope', 0.328659 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and csfla hdrvdp-csf and aging cie';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.4 2.4], 'mask_p', 0.467681,  'psych_func_slope', 0.328659 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', true, 'do_aesl', false, 'do_aod', false, 'do_slum', false }; 
  t = t+1;
end


if( 0 )
  fitseq{t}.name = 'modelfest and csfla new CSF fit hdrvdp_mtf';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.4 2.4] };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.500903,  'psych_func_slope', 0.405881 }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'csfla-2014 new bb filter, hdrvdp_mtf';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = {  };
  fitseq{t}.extra_options = { 'peak_sensitivity', 2.5, 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false }; 
  t = t+1;
end


if( 0 )
  fitseq{t}.name = 'modelfest and updated csfla old CSF';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.07299 1.90448] };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.500903,  'psych_func_slope', 0.405881 }; 
  t = t+1;
end


if( 0 )
  fitseq{t}.name = 'modelfest and updated csfla new CSF hdrvdp_mtf';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.07299 1.90448] };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.500903,  'psych_func_slope', 0.405881  }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and updated csfla CIE glare';
  fitseq{t}.test_set = { 'modelfest', 'csfla' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.07299 1.90448] };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', true, 'mask_p', 0.500903,  'psych_func_slope', 0.405881 }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and csfla-2014 and nachmias new CSF hdrvdp_mtf';
  fitseq{t}.test_set = { 'modelfest', 'csfla-2014', 'nachmias' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.07299 1.90448 2], 'psych_func_slope', 0.405881 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.3424 }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'modelfest and csfla-2014 and nachmias new CSF hdrvdp_mtf';
  fitseq{t}.test_set = { 'modelfest', 'csfla-2014', 'nachmias' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { '*peak_sensitivity', [2.07299 1.90448 2], 'mask_p', 0.500903,  'psych_func_slope', 0.405881 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false  }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'nachmias new CSF hdrvdp_mtf';
  fitseq{t}.test_set = { 'nachmias' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { 'peak_sensitivity', [1.8] };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.3224, 'psych_func_slope', 0.54 }; 
  t = t+1;
end


if( 0 )
  fitseq{t}.name = 'modelfest fixed mask_p and pf';
  fitseq{t}.test_set = { 'modelfest' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = {  };
  fitseq{t}.fit_params = { 'peak_sensitivity', 2 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'mask_p', 0.3224,  'psych_func_slope', 0.600269  }; 
  t = t+1;
end


if( 0 )
  fitseq{t}.name = 'csfla-2014 bb dominant freq, hdrvdp_mtf, masking';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'peak_sensitivity', 2.3 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', false, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_masking', true }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'csfla-2014 bb dominant freq, cie_mtf, masking';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'peak_sensitivity', 2.3 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_cie_glare', true, 'do_aesl', false, 'do_aod', false, 'do_cie_glare', false, 'do_masking', true }; 
  t = t+1;
end

if( 0 )
    fitseq{t}.name = 'mask test';
    fitseq{t}.test_set = { 'complexfest' };
    fitseq{t}.subset = { };
    fitseq{t}.test_subset = {  };
    fitseq{t}.fit_params = { 'sensitivity_correction', -1, ...
        'mask_self', 1.8, 'mask_xo', 1.1, 'mask_xn', 0.5, 'mask_q', 0.340692 };
    fitseq{t}.extra_options = {  };
    t = t+1;
end


if( 0 )
    fitseq{t}.name = 'psych func';
    fitseq{t}.test_set = { 'nachmias' };
    fitseq{t}.subset = { };
    fitseq{t}.test_subset = { };
    fitseq{t}.fit_params = { 'sensitivity_correction', -1 };
    fitseq{t}.extra_options = { };
    t = t+1;
end

if( 0 )
  fitseq{t}.name = 'Updated CSF';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'sensitivity_correction', -1 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true }; 
  t = t+1;
end

if( 0 )
  fitseq{t}.name = 'Updated CSF, no MTF';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'sensitivity_correction', -1 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'do_mtf', false }; 
  t = t+1;
end

if( 1 )
  fitseq{t}.name = 'local adapt';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'sensitivity_correction', 0.2 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true }; 
  t = t+1;
end

if( 1 )
  fitseq{t}.name = 'local adapt cie';
  fitseq{t}.test_set = { 'csfla-2014' };
  fitseq{t}.subset = { };
  fitseq{t}.test_subset = { };
  fitseq{t}.fit_params = { 'sensitivity_correction', 0.2 };
  fitseq{t}.extra_options = { 'disable_lowvals_warning', true, 'mtf', 'cie' }; 
  t = t+1;
end


if( 0 )
fitseq{t}.name = 'mask fit local adapt';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*sensitivity_correction', [ 0 0 0 ], ...
    'mask_self', 1.52283, 'mask_xo', 0.741382, 'mask_xn', 1.13968, 'mask_q', 0.279353 };
fitseq{t}.extra_options = {  };
t = t+1;
end

if( 0 )
fitseq{t}.name = 'mask fit local adapt cie';
fitseq{t}.test_set = { 'complexfest', 'csfflat', 'foley' };
fitseq{t}.subset = {  };
fitseq{t}.test_subset = {  };
fitseq{t}.fit_params = { '*sensitivity_correction', [ 0 0 0 ], ...
    'mask_self', 1.52283, 'mask_xo', 0.741382, 'mask_xn', 1.13968, 'mask_q', 0.279353 };
fitseq{t}.extra_options = { 'mtf', 'cie'  };
t = t+1;
end


calibrate_metric( @hdrvdp_test_wrapper, fitseq, fit_global );
