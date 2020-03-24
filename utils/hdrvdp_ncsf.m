function S = hdrvdp_ncsf( rho, lum, metric_par )
% Neural contrast sensitivity function
%
% S = hdrvdp_csf( rho, lum, metric_par )
%
% This is a naural contrast sensitivity function, which does not account
% for the optical component, nor luminance-dependent component. To compute
% a complete CSF, use: 
%
% CSF = hdrvdp_csf( rho, lum, metric_par ) * hdrvdp_mtf( rho, metric_par ) *
%    hdrvdp_joint_rod_cone_sens( lum, metric_par );
%
% Note that the peaks of nCSF are not normalized to 1. This is to account
% for the small variations in the c.v.i. (sensitivity due to adapting
% luminance). 
%
% Copyright (c) 2011, Rafal Mantiuk <mantiuk@gmail.com>

% Permission to use, copy, modify, and/or distribute this software for any
% purpose with or without fee is hereby granted, provided that the above
% copyright notice and this permission notice appear in all copies.
%
% THE SOFTWARE IS PROVIDED "AS IS" AND THE AUTHOR DISCLAIMS ALL WARRANTIES
% WITH REGARD TO THIS SOFTWARE INCLUDING ALL IMPLIED WARRANTIES OF
% MERCHANTABILITY AND FITNESS. IN NO EVENT SHALL THE AUTHOR BE LIABLE FOR
% ANY SPECIAL, DIRECT, INDIRECT, OR CONSEQUENTIAL DAMAGES OR ANY DAMAGES
% WHATSOEVER RESULTING FROM LOSS OF USE, DATA OR PROFITS, WHETHER IN AN
% ACTION OF CONTRACT, NEGLIGENCE OR OTHER TORTIOUS ACTION, ARISING OUT OF
% OR IN CONNECTION WITH THE USE OR PERFORMANCE OF THIS SOFTWARE.

if 0

    csf_pars = metric_par.csf_params;
lum_lut = log10(metric_par.csf_lums);

log_lum = log10( lum );

par = zeros(length(lum),4);
for k=1:4
    par(:,k) = interp1( lum_lut, csf_pars(:,k+1), clamp( log_lum, lum_lut(1), lum_lut(end) ) );
end

S =  par(:,4) .* 1./((1+(par(:,1).*rho).^par(:,2)) .* 1./(1-exp(-(rho/7).^2)).^par(:,3)).^0.5;
% Inf if rho == 0
S(rho<=1e-4) = 0;

else

%base_size = 0.25;
%area = (base_size*1./rho(:)).^2*pi;

base_size = 1.5;
area = (base_size).^2*pi;

%S = csf_camliv( rho(:), lum(:), area, 1 );

sccsf = SCCSF_PostReceptContrast();

D65_LMS = [0.7347    0.3163    0.0208];
LMS_mean = D65_LMS.* repmat( lum(:), [1 3] );

S = sccsf.sensitivity_coldir( rho(:), LMS_mean, 1, area(:) ) * 10.^metric_par.sensitivity_correction;

%S_peak = hdrvdp_peak_sensitivity( lum(:) );
%S = S./S_peak(:);

S = S ./ hdrvdp_mtf( rho(:), metric_par );

if numel(rho)==numel(S)
    sz = size(rho);
else
    sz = size(lum);
end
S = reshape( S, sz );

end

if( metric_par.do_aesl )

    gamma = 10^metric_par.aesl_base;
    sens_loss = 10.^( (10^metric_par.aesl_slope_freq*log2(rho+gamma))*max(0, metric_par.age-24) );

    %sens_loss = 10.^( (10^metric_par.aesl_slope_age + 10^metric_par.aesl_slope_freq*log2(max(rho,1)) )*max(0, metric_par.age-24) );
    S = S./sens_loss;
end

end