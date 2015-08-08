clf


pix_per_deg = 45;
view_dist = 0.5;

age = [29 64];
COLORs = { '-r', '--r' };

freq = linspace( 0, 0.5, 255 )*pix_per_deg;

for aa = 1:2
        
    psf_cie_wrap = @( theta, pix_area ) psf_cie99( theta, age(aa), 0.5 );
    psf_filter = psf2filter( [512 512], pix_per_deg, view_dist, psf_cie_wrap );
    mid_p = floor((size(psf_filter)+1)/2);
    psf_filter( mid_p(1), mid_p(2) ) = 1; % Because the glare-spread-function is undefined below 0.1 deg
    psf_filter = psf_filter / sum( psf_filter(:) );
    mtf_filter = fft2( psf_filter );
    mtf_filter = abs( mtf_filter );

    plot( freq, mtf_filter(1,1:255), COLORs{aa} );
    hold on;

end

s = .0;
a = 1.;
mtf = (1 - s + a*f.^.5) ./ (1 + a*f.^.5 + .1*f.^2.) + s;
plot( f, mtf, '-b' );

f = freq;
s = .02;
a = 1.3;
mtf = (1 - s + a*f.^.5) ./ (1 + a*f.^.5 + .6*f.^2.) + s;
plot( f, mtf, '--b' );

hold off;
xlabel( 'Frequency [cpd]' );
ylabel( 'Modulation' );
grid on

set( gca, 'XScale', 'log' );
set( gca, 'YScale', 'log' );

xlim( [0.1 32] );
ylim( [0.04 1.1] );

rng = 2.^(-2:1:4);
set( gca, 'XTick', rng );
set( gca, 'XTickLabel', num2str( rng', '%.3g' ) );

legend( 'CIE 29 years', 'CIE 64 years', 'Artal et al. - 29 years', 'Artal et al. - 64 years', 'Location', 'Best'  );