f = logspace( -1, 1.5 );

mp = hdrvdp_parse_options( {} );

clf;

LAs = [0.002 0.02 0.2 2 20 150];

COLORs = { 'm', 'k', 'b', 'g', 'c', 'r' };

for k=1:length(LAs)
   
    plot( log10(f), log10( hdrvdp_mtf(f,mp) .* hdrvdp_csf(f,LAs(k),mp)*hdrvdp_joint_rod_cone_sens(LAs(k),mp) ), COLORs{k} );
    
    hold on
end

hold off

grid on

ylim( [-1.5 2] );