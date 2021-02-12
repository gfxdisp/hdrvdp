test = pfs_read_luminance( '../threshold_stimuli/modelfest/stimuli/s_04.exr' );
reference = pfs_read_luminance( '../threshold_stimuli/modelfest/stimuli/mask.exr' );

tic

options = { 'no_masking', 'true' };

res = hdrvdp3( 'detection', test, reference, 'luminance', 120, options );

toc

fprintf( 1, 'P_det = %g\nQ = %g\n', res.P_det, res.Q);
