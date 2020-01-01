% Test CIVDM on Cornsweet the edge

if ~exist( 'hdrvdp3', 'file' )
    addpath( fullfile( pwd, '..') );
end



ppd = 40;

%% Test 1: two same images

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,10,0.5), getCornsweet(sz,10,0.5), 'luminance', ppd );

civdm_map = hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Two same images', civdm_map );

%% Test 2: Test image at 0.1 cd/m^2, reference at 100 cd/m^2

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,1,0.5), getCornsweet(sz,100,0.5), 'luminance', ppd );

civdm_map = hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Test image at 0.1 cd/m^2, reference at 100 cd/m^2', civdm_map );

%% Test 3: Test image at 100 cd/m^2, reference at 0.1 cd/m^2

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,100,0.5), getCornsweet(sz,0.1,0.5), 'luminance', ppd );

civdm_map = hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Test image at 100 cd/m^2, reference at 0.1 cd/m^2', civdm_map );


%% Test 4: Contrast reduced

sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,100,0.2), getCornsweet(sz,100,0.5), 'luminance', ppd );

civdm_map = hdrvdp_visualize( 'civdm', res.civdm );

pfsview( 'Contrast reduced', civdm_map );
