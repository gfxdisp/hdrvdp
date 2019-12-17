% Test CIVDM on Cornsweet the edge

ppd = 40;

%% Test 1: two same images

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,10,0.5), getCornsweet(sz,10,0.5), 'luminance', ppd, { 'surround_l', -1 } );

civdm_map = ":hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Two same images', civdm_map );

%% Test 2: Test image at 1 cd/m^2, reference at 10 cd/m^2

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,1,0.5), getCornsweet(sz,10,0.5), 'luminance', ppd, { 'surround_l', -1 } );

civdm_map = hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Test image at 1 cd/m^2, reference at 10 cd/m^2', civdm_map );
