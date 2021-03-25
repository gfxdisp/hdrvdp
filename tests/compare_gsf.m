% Compare glare

rho = logspace( log10(2^-3), log10(2^6), 100 );

figure(1);
clf

G_young = hdrvdp_otf_cie99( rho, 25, 1 );
G_old = hdrvdp_otf_cie99( rho, 80, 1 );

metric_par = hdrvdp_parse_options( 'detection', {} );
G_hdrvdp = hdrvdp_mtf( rho, metric_par );

hh(1) = plot( rho, G_young, 'DisplayName', 'CIE young' );
hold on
hh(2) = plot( rho, G_old, 'DisplayName', 'CIE old' );
hh(3) = plot( rho, G_hdrvdp, 'DisplayName', 'HDR-VDP' );
hold off

set_axis_tick_label( 'x', 'frequency', rho );
ylabel( 'Modulation' );

legend( hh );

