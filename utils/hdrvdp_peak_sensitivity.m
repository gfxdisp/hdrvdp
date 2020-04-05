function S = hdrvdp_peak_sensitivity( lum )

freq = logspace( log10(0.5), log10(4), 20 )';
N = length(lum);
freq_all = repmat( freq, [1 N] );
la_all = repmat( reshape(lum,[1 N]), [length(freq) 1] );
%base_size = 0.25;
%area_all = repmat( (base_size./freq).^2*pi, [1 N] );

base_size = 0.5;
area_all = base_size;

%S = csf_camliv( freq_all(:), la_all(:), area_all(:), 1 );

sccsf = SCCSF_PostReceptContrastMat();

D65_LMS = [0.7347    0.3163    0.0208];
LMS_mean = D65_LMS.* repmat( la_all(:), [1 3] );

S = sccsf.sensitivity_coldir( freq_all(:), LMS_mean, 1, area_all(:) );

S = reshape( S, size(freq_all) );
S = max(S);

end