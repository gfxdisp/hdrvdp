

% Find the angular resolution in pixels per visual degree:
% 30" 4K monitor seen from 0.5 meters
ppd = hdrvdp_pix_per_deg( 30, [3840 2160], 0.5 ); 

I_out = hdrread( 'output.hdr' ) * 50; % Units seems to be relative, not absolute, hence x50

i_in = imread2double( 'input.jpg' );
I_in = hdrvdp_gog_display_model( i_in, 200 );


res = hdrvdp3( 'civdm', I_in, I_out, 'rgb-bt.709', ppd, { 'ms_decomp', 'lpyr' } );
%res = hdrvdp3( 'civdm', I_in, I_out, 'rgb-bt.709', ppd );

vis = hdrvdp_visualize( 'civdm', res.civdm, I_out );

clf
imshow( vis );
