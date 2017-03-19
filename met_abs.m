function res = met_abs( sRGB_test, sRGB_ref, options )

opt.thr =  0.0308440036052;
opt.beta = 0.620232540032;

for kk=1:2:length(options)
    opt.(options{kk}) = options{kk+1};
end

l_t = get_luminance( sRGB_test );
l_r = get_luminance( sRGB_ref );

D = abs(l_t-l_r);

res.P_map = 1 - exp( log(0.5) * (D/opt.thr).^opt.beta );

end