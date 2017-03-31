function res = met_abs( sRGB_test, sRGB_ref, options )

% Fitted to lici and sbs
opt.thr = 0.06160565903598371;
opt.beta = 1.612330418497;

for kk=1:2:length(options)
    opt.(options{kk}) = options{kk+1};
end

l_t = get_luminance( sRGB_test );
l_r = get_luminance( sRGB_ref );

D = abs(l_t-l_r);

res.P_map = 1 - exp( log(0.5) * (D/opt.thr).^opt.beta );

end