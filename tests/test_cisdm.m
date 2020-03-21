% test metric performance

R = pfs_read_image( '/home/mantiuk/hdr_data/common_images/memorial.exr' );

T = pfs_read_image( '/home/mantiuk/hdr_data/common_images/memorial_tmo.png' );
Td = 200* T.^2.2 + 1;

tic

options = { 'do_cisdm', 'true', 'peak_sensitivity', 1.9 };

res = hdrvdp( Td, R, 'rgb-bt.709', 30, options );

toc

display( sprintf( 'P_det = %g\nQ_MOS = %g', res.P_det, res.Q_MOS) );
