clf

pix_per_deg = 45;
view_dist = 0.5;

age = [24 73];
COLORs = { 'r', 'g' };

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

hold off;
xlabel( 'Frequency [cpd]' );
ylabel( 'Modulation' );
grid on

legend( '24 years', '73 years' );