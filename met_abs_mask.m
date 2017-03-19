function res = met_abs_mask( sRGB_test, sRGB_ref, options )

%opt.sigma = 4;
%opt.beta = 1.0;
%opt.base_thr = 0.00919622348248;
%opt.mask = 0.412978414995;

opt.sigma = 2.97325233891;
opt.beta = 0.191623023607;
opt.base_thr = 0.0262927036833;
opt.mask = 3.69045363219;

%'base_thr',  ,  'mask',  ,  'beta',  ,  'sigma', 

for kk=1:2:length(options)
    opt.(options{kk}) = options{kk+1};
end

l_t = get_luminance( sRGB_test );
l_r = get_luminance( sRGB_ref );

D = abs(l_t-l_r);

kernel_width = ceil(opt.sigma*3);
kernel_width = kernel_width + 1 - mod( kernel_width, 2 ); % make width an odd number
window = fspecial( 'gauss', kernel_width, opt.sigma );

mu   = filter2(window, l_t, 'same');
sigma_sq = filter2(window, (l_t-mu).^2, 'same');

thr = sqrt( opt.mask * sigma_sq + opt.base_thr^2 );

res.P_map = 1 - exp( log(0.5) * (D./thr).^opt.beta );

end