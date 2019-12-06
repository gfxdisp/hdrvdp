% Test CIVDM on Cornsweet the edge


sz = [512 512];

res = hdrvdp3( 'civdm', getCornsweet(sz,1,0.5), getCornsweet(sz,10,0.5), 'luminance', 40, { 'surround_l', -1 } );

civdm_map = cat( 3, res.cisdm.rev, res.cisdm.loss, res.cisdm.ampl );

pfsview( civdm_map );
